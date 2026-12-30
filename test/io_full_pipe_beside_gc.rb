# A write, flush or close that waits for room in a blocking pipe does not hold off a collection: the thread
# that reads the pipe can run one first.
ENV["SPINEL_WORKERS"] = "4"   # (a write that waits keeps its worker)
require "io/nonblock"
require "tmpdir"

def blocking_pipe
  r, w = IO.pipe
  w.nonblock = false
  io = IO.for_fd(w.fileno, "w", autoclose: false)
  io.sync = false
  [r, w, io]
end

def fill(w)
  w.nonblock = true
  n = 0
  while (put = w.write_nonblock("x" * 4096, exception: false)) != :wait_writable
    n += put
  end
  w.nonblock = false
  n
end

def drain(r)
  s = +""
  while (part = r.read(5000))
    GC.start if s.empty?
    s << part
  end
  s
end

def check(name, full: false)
  r, w, io = blocking_pipe
  before = full ? fill(w) : 0
  writer = Thread.new do
    yield io
    io.close unless io.closed?
    w.close
  end
  sleep 0.05
  GC.start
  got = drain(r)
  writer.join
  rest = got.byteslice(before..)
  puts "#{name}: #{rest.bytesize} #{rest.squeeze[0, 20].inspect}"
  r.close
end

big = "a" * 200_000
check("write") { |io| io.write(big) }
check("puts") { |io| io.puts(big) }
check("print") { |io| io.print(big) }
check("<<") { |io| io << big << "b" }
check("small writes") { |io| 30_000.times { io.write("abcdefgh") } }
check("syswrite") { |io| io.syswrite(big) }
check("flush", full: true) { |io| io.write("kept"); io.flush }
check("close", full: true) { |io| io.write("kept"); io.close }
check("sync=", full: true) { |io| io.write("kept"); io.sync = true }
check("dup", full: true) { |io| io.write("kept"); io.dup.close }

# two writers: each write stays whole
r, w, io = blocking_pipe
writers = %w[a b].map { |c| Thread.new { 5.times { io.write(c * 50_000) } } }
closer = Thread.new { writers.each(&:join); io.close; w.close }
sleep 0.05
GC.start
p drain(r).scan(/a+|b+/).map { |run| run.size % 50_000 }.uniq
closer.join

# a flush beside a write that waits
r, w, io = blocking_pipe
writer = Thread.new { io.write(big) }
sleep 0.05
flusher = Thread.new { io.flush; writer.join; io.close; w.close }
sleep 0.05
GC.start
p drain(r).size
flusher.join

Dir.mktmpdir do |dir|
  fifo = File.join(dir, "fifo")
  File.mkfifo(fifo)
  source = File.join(dir, "source")
  File.write(source, big)
  { "File.write" => -> { File.write(fifo, big) }, "IO.copy_stream" => -> { IO.copy_stream(source, fifo) } }.each do |name, op|
    writer = Thread.new(&op)
    sleep 0.05
    GC.start
    size = File.open(fifo) { |f| sleep 0.05; GC.start; drain(f).size }
    puts "#{name}: #{size} #{writer.value}"
  end
end
