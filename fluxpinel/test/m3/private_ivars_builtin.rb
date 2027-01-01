# The ivars `@__sp_...` of exceptions, classes, records and instances of a subclass
# of a builtin class: the lists leave them out and a copy keeps them.

def x(s) = s.gsub(/0x\h+/, "X")
def t = (yield rescue "#{$!.class}: #{x($!.message)}")
class Dumped
  def initialize(v) = @__sp_v = v
  def v = @__sp_v
  def marshal_dump = [@__sp_v]
  def marshal_load(a)
    @__sp_v = a[0]
  end
end
class Dumped2
  def initialize(v) = @__sp_v = v
  def v = @__sp_v
  def _dump(_) = @__sp_v.to_s
  def self._load(s) = new(s.to_i)
end
p Marshal.load(Marshal.dump(Dumped.new(4))).v, Marshal.load(Marshal.dump(Dumped2.new(5))).v
class Err < StandardError
  def initialize(v)
    super("m")
    @__sp_v = v
    @w = 1
  end
  def v = @__sp_v
end
e = Err.new(2)
p e.v, e.instance_variables, e, e.dup.v, e.dup.instance_variables
puts t { Marshal.load(Marshal.dump(e)).v.inspect }
puts e.exception("n").v, e.clone.v
class Conf
  @__sp_count = 0
  @open = 1
  class << self
    def hit = @__sp_count += 1
  end
end
p Conf.hit, Conf.hit, Conf.instance_variables, Conf.instance_variable_get(:@__sp_count), Conf.hit
module Mod
  @__sp_k = 1
  def self.k = @__sp_k
end
p Mod.k, Mod.instance_variables
class L < Array
  def note(v)
    @__sp_n = v
    @k = 1
    self
  end
  def n = @__sp_n
end
class M < Hash
  def note(v)
    @__sp_n = v
    self
  end
  def n = @__sp_n
end
class S < String
  def note(v)
    @__sp_n = v
    self
  end
  def n = @__sp_n
end
l = L.new([1, 2]).note(7); m = M.new.note(8); s = S.new("a").note(9)
[l, m, s].each { |o| p o, o.instance_variables, o.n, o.dup.n, o.clone.n, o.dup.instance_variables }
puts t { Marshal.load(Marshal.dump(l)).n.inspect }
puts t { Marshal.load(Marshal.dump(m)).n.inspect }
puts t { Marshal.load(Marshal.dump(s)).n.inspect }
P = Struct.new(:a) do
  def note(v)
    @__sp_n = v
    self
  end
  def n = @__sp_n
end
z = P.new(1).note(2)
p z, z.instance_variables, z.n, z.dup.n, z == P.new(1), z.hash == P.new(1).hash
puts t { Marshal.load(Marshal.dump(z)).n.inspect }
require "pp"
require "set"
class Shown
  def initialize = (@a = 1; @__sp_x = 2)
  def instance_variables_to_inspect = [:@a, :@__sp_x]
end
class Only
  def initialize = @__sp_x = 2
end
puts x(Shown.new.inspect), x(Only.new.pretty_inspect), Only.new.instance_eval { @__sp_x }
class Tags < Set
  def note = (@__sp_q = 1; @r = 2; self)
  def q = @__sp_q
end
g = Tags[1, 2].note
p g.instance_variables.include?(:@__sp_q), g.instance_variables.last, g.q, g.dup.q
puts t { Marshal.dump(g) }
