# A keyword keeps its kind where an Array or Hash that a caller passes cannot
# be built as the general one: each class here is also given a literal, which
# a store widens.
def rows = [[1], [2]]

class Handed
  attr_reader :r

  def initialize(xs:) = @r = xs
end
def hand(q) = Handed.new(xs: q)
Handed.new(xs: [3]).r << "s"
p hand(rows[0]).r

class Built
  attr_reader :r

  def initialize(xs:) = @r = xs
end
Built.new(xs: [3]).r << "s"
p Built.new(xs: [1, 2].each_with_object([]) { |v, s| s << v }).r

# a default that reads another keyword
class Default
  attr_reader :r

  def initialize(ws:, xs: ws) = @r = xs
end
a = [1, 2, 3]
Default.new(ws: [3], xs: [4]).r << "s"
p Default.new(ws: a.first(2)).r

# a class held in a local, and an Array from a multiple assignment
class Held
  attr_reader :r

  def initialize(xs:) = @r = xs
end
x, y = rows
Held.new(xs: [3]).r << "s"
k = (k = Held; k.new(xs: y))
p x, k.r

class Pairs
  attr_reader :h

  def initialize(h:) = @h = h
end
pairs = Pairs.new(h: { 1 => 2 })
pairs.h["x"] = :y if a.empty?
p Pairs.new(h: [[1, 2]].to_h).h
