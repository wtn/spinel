# tell, pos, rewind and fsync of a pipe raise, rewind sets lineno to 0, and pwrite asks for a stream open for writing.
def try(name)
  puts "#{name}: #{yield.inspect}"
rescue SystemCallError, IOError => e
  puts "#{name}: #{e.class} #{e.message}"
end

def positions(io)
  try("tell") { io.tell }
  try("pos") { io.pos }
  try("rewind") { io.rewind }
  try("seek") { io.seek(0) }
  try("fsync") { io.fsync }
  try("fdatasync") { io.fdatasync }
end

r, w = IO.pipe
positions(r)
positions(w)
w << "ab\ncd\n"
w.flush
p r.gets
try("read") { r.tell }
p r.gets, r.lineno
mixed = [r, "text", nil][ARGV.size]
try("mixed tell") { mixed.tell }
try("mixed rewind") { mixed.rewind }
try("mixed fsync") { mixed.fsync }
try("nil-safe pos") { mixed&.pos }
try("pwrite to a pipe") { w.pwrite("a", 0) }
try("pwrite to its read end") { r.pwrite("a", 0) }
w.close
p r.read
r.close
try("closed") { r.tell }
IO.popen("echo hi") do |io|
  positions(io)
  p io.read
end

path = "io_position_of_pipe.#{$$}"
begin
  File.write(path, "l1\nl2\nl3\n")
  File.open(path) do |f|
    2.times { f.gets }
    p f.lineno, f.pos
    p f.rewind, f.lineno, f.pos, f.gets, f.lineno
    f.each_line { }
    f.rewind
    f.each_line { |l| print f.lineno, " ", l }
    f.seek(0)
    p f.lineno
    try("pwrite") { f.pwrite("X", 0) }
    try("pwrite of nothing") { f.pwrite("", 0) }
    f.rewind
    f.ungetc("zzz")
    p f.pos
  end
  File.open(path, "r+") do |f|
    f.gets
    p f.pwrite("X", 0), f.pos, f.gets, f.fsync
  end
  p File.read(path)
ensure
  File.delete(path)
end
