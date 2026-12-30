# An Array or Hash passed as a keyword and stored in an instance variable is
# the caller's own: a store that widens the instance variable widens it too.
class Keep
  attr_reader :r

  def initialize(xs:) = @r = xs
  def add(v) = @r << v
end

a = [1, 2, 3]
k = Keep.new(xs: a)
k.r << "s"
p a, k.r, a.equal?(k.r)

b = [1, 2, 3]
Keep.new(xs: b).add(nil)
p b

xs = [1.5]
Keep.new(xs:).r.push(:q)
p xs

# handed on by a method's own keyword, and by super
def keep(xs:) = Keep.new(xs: xs)
c = [4]
keep(xs: c).add(1.5)
p c

class Sub < Keep
  def initialize(xs:, n: 1)
    super(xs: xs)
    @n = n
  end
end
d = [1, 2]
Sub.new(n: 2, xs: d).r << "t"
p d

# a method that is no constructor; a default; a default that reads a keyword
class Later
  attr_reader :r, :s

  def set(xs: [0], ys: xs)
    @r = xs
    @s = ys
    self
  end
end
e = [5]
l = Later.new.set(xs: e)
l.s << "u"
p e, l.r.equal?(l.s)
p Later.new.set.r

# `||=`
class Maybe
  attr_reader :r

  def initialize(xs: nil)
    @r ||= xs
  end
end
f = [1]
Maybe.new(xs: f).r << "v"
p f, Maybe.new.r

# a Hash
class Table
  attr_reader :h

  def initialize(h: {}) = @h = h
end
h = { 1 => 2 }
t = Table.new(h: h)
t.h["x"] = [3]
p h, t.h.equal?(h), Table.new.h

# a keyword that is assigned holds another Array
class Copy
  attr_reader :r

  def initialize(xs:)
    xs = xs.dup
    @r = xs
  end
end
g = [1]
q = Copy.new(xs: g)
q.r << "w"
p g, q.r

# a bare super hands the keyword on
class Base
  attr_reader :r

  def initialize(xs:) = @r = xs
end
class Bare < Base
  def initialize(xs:)
    super
    @n = 1
  end
end
i = [1, 2]
Bare.new(xs: i).r << "x"
p i, Bare.new(xs: i.map { |v| v }).r

# an Array that cannot be built as the general one: a row of a table that a
# method returns
class Row
  attr_reader :r

  def initialize(xs:) = @r = xs
end
def rows = [[1], [2]]
Row.new(xs: [3]).r << "y"
p Row.new(xs: rows[0]).r
