# A SimpleDelegator's public_methods(false) is its target's own public
# methods beside SimpleDelegator's own, __setobj__ and __getobj__.
require "delegate"

s = SimpleDelegator.new("bob")
own = s.public_methods(false)
p own.size, own == ("bob".public_methods(false) | [:__setobj__, :__getobj__])
p own.last(2), own.include?(:upcase), own.include?(:methods), own.include?(:each_slice)
p SimpleDelegator.new(nil).public_methods(false).sort
p SimpleDelegator.new([1, 2]).public_methods(false).include?(:each_slice)
p SimpleDelegator.new(3).public_methods(false).include?(:times)
s.__setobj__([1])
p s.public_methods(false).include?(:upcase), s.public_methods(false).include?(:push)
