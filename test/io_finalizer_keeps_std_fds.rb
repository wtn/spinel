# A collected IO on descriptor 0, 1 or 2 leaves the descriptor open, as
# CRuby's finalizer does, and one made with autoclose: false leaves its
# descriptor open: the program's later output still reaches stdout and stderr.
# An explicit #close of one marks the IO closed and leaves the descriptor open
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
