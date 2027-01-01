# After a read(n) a partial read answers the n bytes the file has, past those
# that the read left in the buffer, and the position follows.
path = "io_partial_after_read_#{$$}.txt"
File.binwrite(path, ("a".."z").to_a.join * 4000)

def try
  yield
rescue IOError => e
  e.class
end

begin
  {
    "readpartial" => ->(f, n) { f.readpartial(n) },
    "sysread" => ->(f, n) { f.sysread(n) },
    "read_nonblock" => ->(f, n) { f.read_nonblock(n) },
    "buffer" => ->(f, n) { b = +"old"; f.readpartial(n, b); b },
  }.each do |name, read|
    File.open(path, "rb") do |f|
      f.read(3)
      sizes = [20_000, 70_000, 50_000].map { |n| s = read.call(f, n); [s.size, s[0, 3], s[-1]] }
      p name, sizes, f.pos, try { read.call(f, 5) }
    end
  end
  File.open(path, "r+b") do |f|
    f.read(3)
    f.readpartial(9000)
    p f.read(4), f.pos, f.getc, f.seek(-2, IO::SEEK_CUR), f.read(3)
  end
  # Threads that share the file get each byte once
  File.binwrite(path, (0...20_000).map { |i| format("%07d\n", i) }.join)
  File.open(path, "rb") do |f|
    reads = [-> { f.read(8) }, -> { f.readpartial(800) }, -> { f.read_nonblock(1600) }]
    lines = reads.map { |r| Thread.new { a = []; while (s = try(&r)).is_a?(String); a.concat(s.lines); end; a } }.flat_map(&:value)
    p lines.size, lines.sort == (0...20_000).map { |i| format("%07d\n", i) }
  end
ensure
  File.delete(path)
end
