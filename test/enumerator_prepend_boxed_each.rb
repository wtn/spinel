# An each prepended to Enumerator whose super hands its block on runs for a
# boxed Enumerator.
module Doubled
  def each(*args, &block)
    $calls = $calls.to_i + 1
    super(*args, &block)
  end
end
class Enumerator; prepend Doubled; end

x = [[4, 5].each, 1]
p x[0].each { |v| p v }
p $calls, x[0].each.class
