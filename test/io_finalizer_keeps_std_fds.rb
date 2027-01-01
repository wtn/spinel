# Descriptors 0 to 2 stay open when an IO on one is closed or collected
p IO.new(1).fileno
GC.start
puts "after 1"
e = IO.new(2)
e = nil
GC.start
io = IO.new(1, autoclose: false)
p io.autoclose?
io = nil
GC.start
puts "after autoclose false"
r, w = IO.pipe
y = IO.new(w.fileno, autoclose: false)
y = nil
GC.start
w.write("q")
w.close
p r.read
f2 = IO.new(1)
f2.close
p f2.closed?
puts "after close 1"
f3 = IO.new(2)
f3.close
begin
  f3.write("x")
rescue IOError => ex
  p ex.message
end
puts "after close 2"
puts "end"
