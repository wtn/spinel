# A send forwarder over a String and an Array, handed a Proc that answers an
# Integer: the map through the forwarded block collects the Proc's values
# into an Integer Array, read back from the boxed proc result with its nil.
def fwd(obj, name, &block) = obj.__send__(name, &block)
p fwd("b", :upcase)
p fwd([3, 1, 2], :sort) { |a, b| b <=> a }
pr = proc { |x| x + 1 }
p fwd([1, 2], :map, &pr)
p fwd([5, 6], :map, &pr).sum
