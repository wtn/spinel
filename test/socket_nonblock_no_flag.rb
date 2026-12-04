# read_nonblock and write_nonblock on a socket say MSG_DONTWAIT per call:
# would-block, exception: false, a full send buffer, a dup that shares the
# open file (whose flags stay as they were, so a later blocking read
# waits), and a closed peer
require "socket"
require "io/nonblock"
require "fcntl"

a, b = UNIXSocket.pair
begin
  a.read_nonblock(10)
rescue IO::WaitReadable => e
  p e.class.ancestors.include?(IO::WaitReadable)
end
p a.read_nonblock(10, exception: false)

p b.write_nonblock("ping")
p a.read_nonblock(10)

# fill the send buffer: write_nonblock answers what fit, then would-block
chunk = "x" * 65536
sent = 0
loop do
  n = b.write_nonblock(chunk, exception: false)
  break if n == :wait_writable
  sent += n
end
p sent > 0
begin
  b.write_nonblock(chunk)
rescue IO::WaitWritable => e
  p e.class.ancestors.include?(IO::WaitWritable)
end
got = 0
while (s = a.read_nonblock(65536, exception: false)).is_a?(String)
  got += s.bytesize
end
p got == sent

# a dup shares the open file: its read_nonblock leaves the flag alone, so
# the original's blocking read still waits for the writer's bytes
d = a.dup
p d.read_nonblock(10, exception: false)
t = Thread.new { sleep 0.05; b.write("late") }
p a.read(4)
t.join
p d.write_nonblock("back"), b.read_nonblock(10)

# a closed peer: EOF for the reader, EPIPE for the writer
b.close
p a.read_nonblock(10, exception: false)
begin
  a.read_nonblock(10)
rescue EOFError => e
  p e.class
end
begin
  a.write_nonblock("gone")
rescue Errno::EPIPE, Errno::ECONNRESET => e
  p e.class
end

# a pipe keeps its own path
r, w = IO.pipe
p r.read_nonblock(5, exception: false), w.write_nonblock("pipe"), r.read_nonblock(5)

# the flag cleared after it was set, on the handle, by fcntl, or on a dup
# that shares the open file: a full send buffer still answers would-block
def fill(a, b, tag)
  chunk = "s" * 50_000
  sent = 0
  loop do
    n = b.write_nonblock(chunk, exception: false)
    break if n == :wait_writable
    sent += n
  end
  got = 0
  while (s = a.read_nonblock(1 << 16, exception: false)).is_a?(String)
    got += s.bytesize
  end
  puts "#{tag} #{sent > 0} #{got == sent}"
end
a, b = UNIXSocket.pair
b.nonblock = true
p b.write_nonblock("x"), a.read_nonblock(1)
b.nonblock = false
fill(a, b, "after nonblock=false")
c, d = UNIXSocket.pair
d.nonblock = true
p d.write_nonblock("y"), c.read_nonblock(1)
d.fcntl(Fcntl::F_SETFL, d.fcntl(Fcntl::F_GETFL) & ~Fcntl::O_NONBLOCK)
fill(c, d, "after fcntl clear")
s1, s2 = UNIXSocket.pair
s3 = s2.dup
s3.nonblock = true
fill(s1, s2, "dup set nonblock")
a, b = UNIXSocket.pair
b.nonblock = true
b.nonblock = false
fill(a, b, "nb toggle, no write between")
s1, s2 = UNIXSocket.pair
s3 = s2.dup
s3.nonblock = true
p s2.write_nonblock("z"), s1.read_nonblock(1)
s3.nonblock = false
fill(s1, s2, "dup toggled after cache")
