class Cell
  class << self
    attr_reader :tbl
  end

  @tbl = { arr: [1] }
end

class Sub < Cell
end

module Reg
  class << self
    attr_reader :tbl
  end

  @tbl = { rows: [{ arr: [1] }, { arr: [2] }] }
end

class Held
  class << self
    attr_reader :tbl
  end

  def self.setup(t)
    @tbl = t
  end
end

class Meth
  def self.tbl = @tbl
  @tbl = { arr: [1] }
end

class Cvar
  @@tbl = { arr: [1] }
  def self.tbl = @@tbl
end

Cell.tbl[:arr][0] = :sym
p Cell.tbl
p Sub.tbl

Reg.tbl[:rows].last[:arr][0] = 1.5
p Reg.tbl

t = { arr: [1] }
Held.setup(t)
Held.tbl[:arr][0] = "s"
p t

Meth.tbl[:arr][0] = :sym
p Meth.tbl

Cvar.tbl[:arr][0] = 2.5
p Cvar.tbl
