# The mode of IO.for_fd, IO.new, IO.open and File.for_fd: open(2) flags, a mode: keyword, and nil
require "tmpdir"

path = File.join(Dir.tmpdir, "io_for_fd_mode_#{Process.pid}")
f = File.open(path, "w+")
f.write("abc")
f.flush
n = f.fileno

def sides(io)
  r = begin
    io.rewind
    io.read
  rescue IOError => e
    e.message
  end
  w = begin
    io.write("x")
    io.flush
    :written
  rescue IOError => e
    e.message
  end
  p [io.class, r, w]
end

sides(IO.for_fd(n, File::WRONLY, autoclose: false))
sides(IO.new(n, File::RDONLY, autoclose: false))
sides(IO.open(n, File::WRONLY, autoclose: false))
sides(File.for_fd(n, File::WRONLY, autoclose: false))
sides(File.for_fd(n, File::RDWR, autoclose: false))
sides(File.for_fd(n, mode: "w", autoclose: false))
sides(IO.open(n, mode: "r", autoclose: false))
sides(IO.for_fd(n, mode: File::RDONLY, autoclose: false))
sides(File.for_fd(n, autoclose: false))

[File::RDONLY, "r", nil].each do |m|
  sides(IO.for_fd(n, m, autoclose: false))
  sides(File.for_fd(n, mode: m, autoclose: false))
end
sides(IO.for_fd(n, nil, mode: "r", autoclose: false))

begin
  File.for_fd(n, "r", mode: "r", autoclose: false)
rescue ArgumentError => e
  p e.message
end

f.close
File.delete(path)

# a mode converted by to_int
class Flag
  def initialize(n) = @n = n
  def to_int = @n
end
[IO.new(IO.sysopen(__FILE__), Flag.new(File::RDONLY)), IO.for_fd(IO.sysopen(__FILE__), mode: Flag.new(0))].each do |f|
  p f.gets.size > 1
  f.close
end
r, w = IO.pipe
f = IO.new(w.fileno, 1.5, autoclose: false)
f.puts "float"
f.flush
p r.gets, (f.read rescue $!.class)
