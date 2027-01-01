# IO#sysread and #sysseek raise IOError while an earlier read holds bytes in
# the buffer, and read on where that read took its bytes from the descriptor
require "tmpdir"

def try
  p yield
rescue IOError, ArgumentError => e
  puts "#{e.class}: #{e.message}"
end

def either(io, flag) = flag ? io : 3

path = File.join(Dir.tmpdir, "spinel_sysread_buffered_#{$$}")
File.binwrite(path, "ab\ncdefgh\nij\n")
begin
  buffered = {
    getc: ->(f) { f.getc }, getbyte: ->(f) { f.getbyte }, gets: ->(f) { f.gets }, eof: ->(f) { f.eof? },
    each_char: ->(f) { f.each_char { break } }, ungetc: ->(f) { f.ungetc("z") }, ungetbyte: ->(f) { f.ungetbyte(65) },
    gets_partial: ->(f) { f.gets; f.readpartial(2) }, getc_read: ->(f) { f.getc; f.read(2) },
    read_eof: ->(f) { f.read(3); f.eof? }, read_gets: ->(f) { f.read(3); f.gets },
  }
  direct = {
    none: ->(f) {}, read: ->(f) { f.read(3) }, read_all: ->(f) { f.read }, partial: ->(f) { f.readpartial(2) },
    nonblock: ->(f) { f.read_nonblock(2) }, sysread: ->(f) { f.sysread(2) }, seek: ->(f) { f.gets; f.seek(1) },
    rewind: ->(f) { f.gets; f.rewind }, tell: ->(f) { f.gets; f.tell }, ungetc_getc: ->(f) { f.ungetc("z"); f.getc },
    drained: ->(f) { f.gets; f.readpartial(100) }, last: ->(f) { nil while f.gets },
  }
  [buffered, direct].each do |reads|
    reads.each do |name, read|
      puts name
      File.open(path) { |f| read.call(f); try { f.sysread(4) } }
      File.open(path) { |f| read.call(f); buffer = +"q"; try { f.sysread(4, buffer) }; p buffer }
      File.open(path) { |f| read.call(f); try { [f.sysseek(4), f.sysread(2)] } }
      File.open(path) { |f| read.call(f); io = either(f, true); try { io.sysread(4) } }
    end
  end

  File.open(path) do |f|
    f.getc
    buffer = +"q"
    p f.sysread(0), f.sysread(0, buffer), buffer
    try { f.sysread(-1) }
    try { f.sysread(3) }
    p f.read
  end

  reader, writer = IO.pipe
  writer << "one\ntwo\n"
  p reader.gets
  try { reader.sysread(3) }
  p reader.readpartial(9)
  writer << "three"
  p reader.sysread(2), reader.sysread(9)
  writer.close
  reader.close
  # flush drops what was pushed back ahead of the start
  File.open(path) { |f| f.ungetc("z"); f.flush; p f.sysseek(1), f.sysread(2) }
  File.open(path) { |f| f.ungetbyte(65); f.flush; p f.pos, f.read(2) }
ensure
  File.delete(path)
end
