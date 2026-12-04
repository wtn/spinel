# A method of a reopened Hash or Array that hands its `&b` to a builtin
# iterator returns the builtin's Enumerator when it is called with no block.
class Hash
  def pick(&b) = to_a.select(&b)
  def select(&b) = super
  def map(&b) = super
end
class Array
  def twice(&b) = map(&b)
  def reject(&b) = super
end
h = { a: 1, b: 2, c: 3 }
e = h.pick
p e.class
p e.to_a
p h.pick { |pair| pair[1] > 1 }
e = h.select
p e.class
p e.to_a
p h.select { |pair| pair[1] < 3 }
p h.select { |k, v| v > 1 }
e = h.map
p e.class
p h.map { |k, v| v }
a = [1, 2, 3]
e = a.twice
p e.class
p e.to_a
p a.twice { |v| v * 2 }
e = a.reject
p e.class
p a.reject { |v| v > 1 }
