class Sink
  def write(*a) = (@a ||= []).concat(a)
  attr_reader :a
end
def Warning.warn(m, category: nil)
  print "own "
  super
end
$stderr = Sink.new
warn "a", "b"
warn "c", category: :experimental
p $stderr.a
