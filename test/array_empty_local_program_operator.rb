# An operator that the program defines in Array receives the object itself, also from a local assigned only []
class Ints; def to_ary = [7, 8]; end
class Array
  def +(o) = o.class
  def |(o) = [:or, o.class]
  def <=>(o) = o.class
  def union(*o) = o.map(&:class)
  def named(o) = [:named, o.class]
  alias - named
  alias_method :*, :named
end
module Pre; def &(o) = [:pre, o.class]; end
Array.prepend(Pre)
a = []
p a + Ints.new, a | Ints.new, a <=> Ints.new, a & Ints.new, a - Ints.new, a.union(Ints.new, Ints.new)
p [] + Ints.new, [1] + Ints.new, [] & Ints.new
p [] - Ints.new, ([]) - Ints.new, [1] - Ints.new, [] * Ints.new, a * Ints.new
def m(x = []) = x + Ints.new
p m, m([1])
p a.difference(Ints.new, Ints.new), a.concat(Ints.new)
