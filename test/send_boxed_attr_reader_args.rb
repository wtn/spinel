# A call that passes a splat, a double splat, keywords or a block to an attr
# reader (attr_reader, attr_accessor, an alias of one) on a receiver of more
# than one class: the reader answers the field when the call passes nothing,
# and raises ArgumentError for what it does pass, as in CRuby.
class Cfg
  attr_reader :name
  attr_accessor :size
  alias title name
  def initialize(n, s) = (@name = n; @size = s)
end
class Sub < Cfg; end
class Calc
  def name(*a) = [:calc, a]
  def size = 7
  def title(k: 0) = [:t, k]
end

objs = [Cfg.new("a", 1), Sub.new("b", nil), Calc.new]

def call_splat(x, *a) = x.name(*a)
def call_kw(x, **k) = x.size(**k)
def call_blk(x, &b) = x.title(&b)
def call_all(x, *a, **k, &b) = x.name(*a, **k, &b)

def show
  yield
rescue ArgumentError => e
  e.message
end

objs.each do |o|
  p call_splat(o)
  p call_kw(o)
  p call_blk(o) { 1 }
  p call_all(o)
end

c = objs[0]
p show { call_splat(objs[0], 1) }
p show { call_splat(objs[1], 1, 2) }
p show { call_kw(objs[0], z: 1) }
p show { call_all(objs[1], 3, z: 1) }
p show { objs[0].name(1) }
p show { objs[1].size(a: 1) }
p call_splat(objs[2], 1, 2)
p call_all(objs[2], 1, k: 2)

# the count in the message: a splat's elements and the keywords, which CRuby
# leaves out beside positional arguments a splat gave
def count
  yield
rescue ArgumentError => e
  e.message[/given \d+/]
end
a = [3]; two = [3, 4]; none = []; k = {z: 1}
r = objs[1]
p count { r.name(*a, **k) }
p count { r.name(*two, **k) }
p count { r.name(*none, **k) }
p count { r.name(7, *a, **k) }
p count { r.name(7, z: 1) }
p count { r.name(7, **k) }
p count { r.name(*a) }
p count { r.name(**k) }
p count { r.name(*a, z: 1) }
p r.name(*none, **{})
