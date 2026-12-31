require_relative "except"
IO.pipe do |r, w|
  p Except.ready(r.fileno, w.fileno)
  w.write("x")
  w.flush
  p Except.ready(r.fileno, w.fileno)
end
