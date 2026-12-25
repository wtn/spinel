# An alias in a reopened Enumerable of a name a literal receiver's class
# has of its own: Array#size and Array#length are Array's methods.
module Enumerable
  alias size count
  alias length count
end
p [1].size
p [1, 2].length
p({a: 1}.size)
p (1..3).size
