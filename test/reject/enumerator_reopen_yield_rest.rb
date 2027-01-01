# A method prepended to Enumerator whose super takes a block that gathers what it yields: refused.
module Gathered
  def each_with_index = super { |*x| yield(*x) }
end
class Enumerator; prepend Gathered; end
[1, 2].each.each_with_index { |v, i| p [v, i] }
