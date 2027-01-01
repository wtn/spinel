# A == that the program gives TrueClass or FalseClass answers from where its def has run.
def typed(flag) = [flag == 5, flag != 5, flag == true, flag&.==(5)]
def boxed(value) = value == 5
def both = [typed(true), typed(false), [true, false, 5, nil].map { |v| boxed(v) }]
later = -> { [true, 1].map { |v| v == 5 } }

p both, later.call

class TrueClass
  def ==(other) = other == 5 || super
  def same(other) = self == other
end
p both, later.call, true.same(5), true.same(true)

class FalseClass
  def ==(other) = other == 5 || equal?(other)
end
p both

class TrueClass
  def ==(other) = other == 6
end
p both, later.call, true.same(6)
