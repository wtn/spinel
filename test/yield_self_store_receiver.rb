# A block an Object method yields `self` to takes the receiver of the call
# that hands the block; a store through the block's parameter widens that
# receiver's Hash, and a call on another receiver stays as typed.
class Object
  def tap2
    yield self
    self
  end
end
h = {a: 1}
h.tap2 { |x| x[:b] = "two" }
p h
g = {c: 1}
k = [g, 5][ARGV.size]
k.tap2 { |x| x[:d] = :sym if x.is_a?(Hash) }
p g
other = {e: 1}
other.tap2 { |x| p x[:e] + 1 }
p 5.tap2 { |x| x + 1 }
