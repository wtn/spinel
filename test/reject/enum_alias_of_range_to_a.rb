# Range#to_a goes on to Enumerable's, so the alias runs. (CRuby prints 3.)
module Enumerable
  alias to_a count
end
p((1..3).to_a)
