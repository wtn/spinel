# IO.open(fd) is IO.new with a block that closes the IO; File.for_fd is
# IO.for_fd that returns a File.
require "tmpdir"

def open_fds = (3..255).count { |n| IO.for_fd(n, autoclose: false).close || true rescue false }

path = File.join(Dir.tmpdir, "io_open_fd_#{Process.pid}")
File.write(path, "one\ntwo\n")
def fd(path) = IO.sysopen(path)

# the first read opens the runtime's own descriptor
File.open(path) { |f| f.gets }
before = open_fds

io = IO.open(fd(path))
p io.class, io.gets
io.close

kept = nil
p IO.open(fd(path)) { |f| kept = f; f.gets }
p kept.closed?
p IO.open(fd(path), "r") { |f| f.class }
p IO.open(fd(path)) { |f| f.close; :closed }
IO.open(fd(path), &nil).close

begin
  IO.open(fd(path)) { |f| kept = f; raise ArgumentError, "out" }
rescue ArgumentError => e
  p e.message, kept.closed?
end

p IO.open(fd(path)) { |f| kept = f; break :broke }
p kept.closed?
p catch(:done) { IO.open(fd(path)) { |f| kept = f; throw :done, :thrown } }
p kept.closed?

def first_line(n) = IO.open(n) { |f| return f.gets }
p first_line(fd(path))

n = IO.sysopen(path)
IO.open(n, autoclose: false) { |f| p f.gets }
again = IO.for_fd(n)
p again.fileno == n
again.close

f = File.for_fd(fd(path))
p f.class, f.gets
f.close

f = File.for_fd(fd(path), "r")
p f.is_a?(File), f.read
f.close

n = IO.sysopen(path)
f = File.for_fd(n, autoclose: false)
p f.class, f.autoclose?
f.close
again = IO.for_fd(n)
p again.fileno == n
again.close

io = IO.for_fd(fd(path))
p io.class
io.close

begin
  IO.open(-1)
rescue => e
  p e.class
end
begin
  File.for_fd(-1)
rescue => e
  p e.class
end

p open_fds - before

class Db
  def self.open(name)
    yield "db:#{name}"
  end
end
p Db.open("x") { |s| s }

a = [fd(path), "r"]
p IO.open(*a) { |f| f.gets }
one = [fd(path)]
f = IO.open(*one)
p f.gets
f.close

mode = ["r"]
p IO.open(fd(path), *mode) { |f| f.gets }
f = IO.open(fd(path), *mode)
p f.gets
f.close

f = IO.new(fd(path), *mode)
p f.gets
f.close
f = File.new(path, *mode)
p f.gets
f.close
[[], mode].each do |m|
  f = File.for_fd(fd(path), *m)
  p f.class, f.gets
  f.close
end
none = []
[1].each do
  p IO.open(fd(path), *none, mode: "r") { |f| f.gets }
  p IO.open(fd(path), *mode, external_encoding: "UTF-8") { |f| f.gets }
  f = IO.open(fd(path), *none, mode: "r")
  p f.gets
  f.close
end

def wrong
  yield
rescue ArgumentError => e
  p e.message
end
wrong { File.for_fd }
wrong { File.for_fd(1, "r", {}) }
wrong { File.for_fd(1, "r", 3, autoclose: false) }

File.delete(path)
