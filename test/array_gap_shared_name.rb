# A write past the end of an Array through one name leaves nil where another name reads it

def show(a)
  p a.map { |x| x.nil? }
  a.each { |x| p x }
end

class Box
  attr_accessor :list
end

class Holder
  attr_reader :list
  def initialize(list)
    @list = list
  end
end

class Sub < Holder
  def list = super
end

Row = Struct.new(:list)
Point = Data.define(:list)

a = [1]
box = Box.new
box.list = a
box.list[3] = 2
p a.map { |x| x.nil? }
a.each { |x| p x }

b = [1.5]
Holder.new(b).list[2] = 2.5
p b.map { |x| x }

c = [1]
Sub.new(c).list[2] = 2
p c.map { |x| x }

d = [1]
row = Row.new(d)
row.list[2] = 2
p d.map { |x| x }

e = [1]
point = Point.new(list: e)
point.list[2] = 2
p e.map { |x| x }

f = [1]
$shared = f
$shared[2] = 2
p f.map { |x| x }

class Registry
  @@list = [0]
  def self.list = @@list
  def self.list=(v)
    @@list = v
  end
end
g = [1]
Registry.list = g
Registry.list[2] = 2
p g.map { |x| x }

h = i = j = [1]
h[2] = 2
p i.map { |x| x }, j.map { |x| x }

k = [1, 2, 3]
other = Box.new
other.list = k
other.list.map! { |x| x == 2 ? nil : x }
p k.map { |x| x.nil? }

TABLE = [1]
TABLE[2] = 2
p TABLE.map { it }, TABLE.map { |x| x.nil? }
TABLE.each { |x| p x }

module Config
  RATES = [0.5]
  def self.grow
    RATES[2] = 1.5
  end
end
Config.grow
p Config::RATES.map { |x| x }

l = [1]
ALIAS = l
ALIAS[2] = 2
p l.map { |x| x }

FULL = [1, 2, 3]
FULL[2] = 4
p FULL.sum, FULL.map { |x| x + 1 }
show(FULL)
