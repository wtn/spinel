# A delegator's methods are its target's beside its own, also where the
# target is a builtin value in a box that may hold a delegator, and a
# builtin value beside a delegator lists its own methods.
require "delegate"

class F
  def own = 1
end
s = SimpleDelegator.new("bob")
p s.methods.include?(:upcase), s.methods.include?(:__getobj__)
p s.public_methods.include?(:upcase), s.public_methods(true).include?(:__setobj__)
xs = [SimpleDelegator.new(3), F.new, "str", 4, nil]
xs.each { |x| p [x.methods.include?(:own), x.methods.include?(:times), x.methods.include?(:upcase)] }

# a delegator of each kind of target lists the target's methods
class U
  def u = 1
end
[U.new, [1, 2], "s", 5, { a: 1 }].each do |t|
  d = SimpleDelegator.new(t)
  p [d.methods.include?(:u), d.methods.include?(:upcase), d.methods.include?(:each_slice),
     d.methods.include?(:__getobj__), d.public_methods.include?(:u), d.public_methods.include?(:times)]
end
d = SimpleDelegator.new(U.new)
def d.z = 1
p d.singleton_methods
