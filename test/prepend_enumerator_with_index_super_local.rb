# The value of a with_index with a block, where the prepended with_index holds its super in a local, and a second module's
# calls that one.
module Held
  def with_index(offset = 0)
    result = super
    result
  end
end
module Outer
  def with_index(*args) = super
end
Enumerator.prepend(Held)
Enumerator.prepend(Outer)

e = { a: 1, b: 2 }.each
p e.with_index(1) { |v, i| i }
p e.with_index { |v, i| i }.size
m = [7, 8].map
p m.with_index(1) { |v, i| v * i }
p m.with_index(1).to_a
