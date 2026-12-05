# A delegator's singleton_methods are its own, Kernel's list.
require "delegate"

s = SimpleDelegator.new("bob")
p s.singleton_methods
def s.extra = 1
p s.singleton_methods, s.extra, s.upcase
