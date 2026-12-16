# An untyped Hash.new or Hash.new(default) that a block answers is the
# value of the yield, and as a statement it builds a Hash and drops it.
def via; yield; end
def via_bind(&b) = b.call
def via_tail; r = yield; r; end

g = via { Hash.new(0) }
g[:a] += 3
p g
p g[:missing]

h = via { Hash.new }
h[1] = 2
p h
p via { Hash.new }
c = via_tail { Hash.new(7) }
p c[:z]
d = via_bind { Hash.new(1) }
p d[:z]
x = via { Hash.new }
x[:k] ||= []
x[:k] << 1
p x

Hash.new
Hash.new(0)
p :done
