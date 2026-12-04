# A block a send by a run-time name hands each of its arms, beside a
# method_missing forwarder that hands one to each_slice: each arm's body
# reads the block's parameter as its own slot, not as the each_slice arm
# typed it (an Array), and the program builds and answers as CRuby's
class W
  def initialize(a) = @a = a
  def method_missing(n, *args, &b) = @a.__send__(n, *args, &b)
end
def s(o, m, *a, &b) = o.__send__(m, *a, &b)
k = ARGV.size
p s([[1, 2, 3], +"abc"][k], :map) { |x| x.to_s }
p s([[1, 2, 3], +"abc"][k], :select) { |x| x.to_s != "2" }
w = W.new([1, 2])
p w.each_slice(2).to_a
