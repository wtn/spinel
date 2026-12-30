# An Array that a signature-typed parameter holds is the caller's own there,
# also beside a keyword whose instance variable is widened by a store.
class Mixed
  attr_reader :r

  def initialize(xs:) = @r = xs
  def push(v) = @r << v
end

class Typed
  attr_reader :r

  #: (xs: Array[Integer]) -> void
  def initialize(xs:)
    @r = xs
  end

  #: (Array[Integer]) -> Integer
  def self.add(xs)
    xs << 4
    xs.size
  end
end

a = [1, 2]
t = Typed.new(xs: a)
t.r << 3
p a
p Typed.add(a)
p a
p Mixed.new(xs: a).push("s")

# one under two names
c = [5]
d = c
Typed.new(xs: d).r << 6
p c
p Mixed.new(xs: c).push("u")

# a caller whose own signature types the Array
class Filled
  attr_reader :r

  def initialize(xs:) = @r = xs
  def fill = @r = [1, "s"]
end
class Maker
  #: (Array[Integer]) -> Filled
  def of(a) = Filled.new(xs: a)

  #: (xs: Array[Integer]) -> Filled
  def by(xs:) = Filled.new(xs: xs)
end
p Maker.new.of([7, 8]).r, Maker.new.by(xs: [9]).r
m = Maker.new.of([7])
m.fill
p m.r

# a method whose signature types the Array it returns
class Taker
  attr_reader :r

  def initialize(xs:) = @r = xs
  def add(v) = @r << v
end
#: () -> Array[Integer]
def ints = [1]
u = Taker.new(xs: ints)
u.r << "v"
p u.r

class Beside
  attr_reader :r

  def initialize(xs:) = @r = xs
end
e = [2]
Beside.new(xs: e).r << nil
p Beside.new(xs: ints).r

# the Array such a method returns is the caller's own
class Store
  def self.put(v) = @list = v
  def self.push(v) = @list << v

  #: () -> Array[Integer]
  def self.list = @list
end
class Other
  attr_reader :r

  def initialize(xs:) = @r = xs
end
f = [1]
Store.put(f)
Other.new(xs: f)
Other.new(xs: [5]).r << "w"
Store.push(9)
p f, Store.list
