# An untyped Array.new that a block answers is the value of the yield, and
# an index or a method call on the yield's answer reads it.
def via; yield; end
def via_tail; r = yield; r; end

p via { Array.new }
x = via { Array.new }
x << 1
x << 2
p x
p via { Array.new }.size
p via { Array.new }.empty?
y = via_tail { Array.new }
y.push(3)
p y
p via { Hash.new(5) }[:q]
p via { Hash.new(5) }.fetch(:q, 9)
h = via { Hash.new(5) }
h[:a] += 1
p h
p via { Hash.new }[:q]
