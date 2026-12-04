# grep and grep_v with a block through a method_missing that sends the
# name on with its block, on an Integer Array, in a program whose calls
# of the forwarder each have a block: the block's values are the result.
class W
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
end
w = W.new([1, 2, 3, 10])
p w.grep(2..5) { |x| x * 2 }
p w.grep_v(2..5) { |x| x + 1 }
p w.grep(Integer) { |x| x.to_s }
p w.map { |x| x + 1 }
