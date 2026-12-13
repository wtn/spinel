class Cell
  attr_accessor :tbl
end

class Hand
  def tbl=(v)
    @tbl = v
  end

  def tbl = @tbl
end

class Klass
  class << self
    attr_accessor :tbl
  end
end

class Put
  def put(c) = c.tbl[:arr][0] = "s"
end

c = Cell.new
c.tbl = { arr: [1] }
c.tbl[:arr][0] = "s"
p c.tbl

h = Hand.new
h.tbl = { arr: [1] }
h.tbl[:arr][0] = :sym
p h.tbl

Klass.tbl = { arr: [1] }
Klass.tbl[:arr][0] = 2.5
p Klass.tbl

o = Cell.new
o.tbl ||= { arr: [1] }
o.tbl[:arr][0] = "s"
p o.tbl

d = Cell.new
d.tbl = {}
d.tbl[:k] ||= [1]
d.tbl[:k][0] = "s"
p d.tbl

e = Cell.new
e.tbl = { arr: [1] }
Put.new.put(e)
p e.tbl

t = {}
t[:k] = [1]
t[:k][0] = "s"
p t

u = {}
u[:k] ||= [1]
u[:k] << 2.5
p u

a = []
a << [1]
a[0][0] = "s"
p a

alias_t = {}
alias_t[:k] = [1]
b = alias_t[:k]
b[0] = :sym
p alias_t
