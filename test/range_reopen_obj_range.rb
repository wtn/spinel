# A method the program defines in Range runs for a Range of objects, ahead
# of the builtin's (CRuby prints :overridden).
class V
  include Comparable
  attr_reader :n
  def initialize(n) = @n = n
  def <=>(o) = n <=> o.n
  def succ = V.new(n + 1)
end
class Range
  def map
    :overridden
  end
end
p (V.new(1)..V.new(2)).map { |v| v.n }
