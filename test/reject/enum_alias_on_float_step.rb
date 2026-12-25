# A step is an Enumerator, which has no sum of its own. (CRuby prints 3.)
module Enumerable
  alias sum count
end
p((1.0..3.0).step(1.0).sum)
