# Numeric's own coerce, % on a subclass, and dup and clone, which answer the object
class Bare < Numeric; end
class Half < Numeric; def to_f = 2.5; end
class Cents < Numeric
  attr_reader :v
  def initialize(v) = @v = v
  def raw(o) = o.is_a?(Cents) ? o.v : o
  def /(o) = @v / raw(o)
  def *(o) = Cents.new(@v * raw(o))
  def -(o) = Cents.new(@v - raw(o))
  def <=>(o) = @v <=> raw(o)
  def inspect = "C(#{@v})"
end
def try
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message}"
end

h = Half.new
b = Bare.new
c = Cents.new(17)

# coerce: two of one class as they are, others as Floats
try { b.coerce(b).map { |x| x.equal?(b) } }
[1, 2.0, 1/2r, 2**70, "3.5", "x", nil, true, :a, Object.new.class, Bare.new].each { |x| try { h.coerce(x) } }
try { b.coerce(h) }
try { b.coerce(1) }
try { h.coerce }
try { h.coerce(1, 2) }
p h.respond_to?(:coerce), Bare.instance_method(:coerce).owner

# the operators of a number, and -@
try { 1 + h }
try { 1.5 * h }
try { 2r + h }
try { 2**70 - h }
try { 7.divmod(h) }
try { 7 > h }
try { [1, h].sum }
try { -h }
try { 1 + b }
try { -b }

# a coerce that the program undefines, overrides, or hides
class None < Half; undef_method :coerce; end
class Super < Half; def coerce(o) = super.reverse; end
class Hidden < Half; def respond_to?(m, all = false) = m == :coerce ? false : super; end
try { 1 + None.new }
try { 1 - Super.new }
try { 1 + Hidden.new }

# % by the div, the * and the - of the object
try { c % 5 }
try { c % Cents.new(5) }
try { c.divmod(5) }
try { c.remainder(Cents.new(5)) }
try { c % 0 }
try { [c].map { |x| x % 3 } }
try { c.send(:%, 4) }
try { b % 3 }
class NoMod < Cents; undef_method :%; end
class Mod < Cents; def %(o) = [:mine, super]; end
try { NoMod.new(1) % 3 }
try { Mod.new(7) % 3 }

# dup and clone
class Copied < Numeric; attr_accessor :z; def initialize_copy(o) = puts("copied"); end
i = Copied.new
i.z = 3
p i.dup.equal?(i), i.clone.equal?(i), i.clone(freeze: true).equal?(i), i.clone(freeze: nil).equal?(i)
try { i.clone(freeze: false) }
try { i.clone(freeze: 1) }
try { i.dup(1) }
p i.frozen?
class Own < Numeric; def dup = :own; end
p Own.new.dup

# where a number does not ask coerce: the order of a Complex and of an
# infinite Float, remainder by the < and > of the object, % of a Rational
[1i, Complex(2, 0), Float::INFINITY, -Float::INFINITY, 1, 2r].each { |n| [b, h, c].each { |x| try { n <=> x } } }
class Less < Half; def <(o) = true; def >(o) = false; end
[1, -7, 0, 1.5, 0.0, Float::NAN, 2**70].each { |n| [b, h, Less.new].each { |x| try { n.remainder(x) } } }
class Div < Cents
  def coerce(o) = [Cents.new(o), self]
  def floor = 1
end
[2r, 7/2r].each do |n|
  [b, h, Div.new(2), Div.new(0)].each do |x|
    try { n % x }
    try { n.modulo(x) }
    try { n.div(x) }
  end
end
