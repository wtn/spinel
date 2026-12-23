# A method that a reopened Object or Kernel defines under a name IO has, on a value that may be of several classes.
class Object
  def close = "own close"
  def read = "own read"
  def path = "own path"
  def eof? = "own eof?"
  def fileno = "own fileno"
  def write(a, b = 1) = [a, b]
  def seek(n) = n
  def sync=(v)
    $v = v
  end
  def getc = yield
  def puts(*a) = a
  def mode = "own mode"
  private def tell = 1
end
module Kernel
  def rewind = "own rewind"
end

[[1], :q, nil, 2.5].each do |x|
  p x.close, x.read, x.path, x.eof?, x.fileno, x.rewind, x.mode
  p x.write(3), x.write(3, 4), x.seek(5), x.getc { 6 }, x.puts(7)
  x.sync = x
  p $v
  begin
    x.tell
  rescue NoMethodError => e
    p e.message
  end
end

# an IO beside them keeps its own
r, w = IO.pipe
[w, 1].each { |x| p x.write("hi") }
[w, 1].each { |x| p x.close }
[r, 1].each { |x| p x.read, x.eof?, x.fileno == "own fileno" }
f = File.open(__FILE__)
[f, 1].each { |x| p x.path.end_with?(".rb"), x.seek(3) }
f.close
q = Queue.new
[q, 1].each { |x| p x.close.class }
