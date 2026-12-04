# A delegator's methods and public_methods are its target's beside its own,
# with the `all` flag passed on to the target's list.
require "delegate"

s = SimpleDelegator.new("bob")
p s.methods.include?(:upcase), s.methods.include?(:__getobj__)
p s.methods(true).include?(:upcase), s.methods(false).include?(:upcase)
p s.public_methods.include?(:upcase), s.public_methods(true).include?(:__setobj__)
p s.methods.include?(:no_such_method)
p s.methods.size, s.public_methods.size, s.methods.include?(:marshal_dump), s.methods.include?(:marshal_load)
p s.methods(false), s.methods(nil)
f = s.methods.size > 0
p s.methods(!f)

a = SimpleDelegator.new([1, 2])
p a.methods.include?(:each_slice), a.methods(false).include?(:each_slice)
