# a class under Proc: its instances keep the class, the block and the ivars
def er
  yield
rescue => e
  p [e.class, e.message.sub(/0x\h+/, "X")]
end
def text(s) = s.sub(/0x\h+/, "X")

class C < Proc; end
c = C.new { :ok }
p [c.call, c.(), c[], c.yield, c === 1, c.class, c.is_a?(Proc), Proc === c, C === c, c.instance_of?(Proc)]
p [c.lambda?, c.arity, c.parameters, c.source_location.last, c.binding.class, c.frozen?]
puts text(c.inspect), text("#{c}")
puts text([c].inspect)
er { C.new }
er { C.new(1) { } }
er { C.allocate }
er { Marshal.dump(c) }

# initialize with arguments and super, ivars, own methods and an own call
class D < Proc
  attr_reader :a, :k, :given
  def initialize(*a, **k)
    super()
    @a = a
    @k = k
    @given = block_given?
  end
  def call(*x) = [:own, super(*x)]
end
d = D.new(1, z: 2) { |x| x }
p [d.a, d.k, d.given, d.call(5), d.(6), d[7], d.yield(8), d === 9]
p [[5].map(&d), d.instance_variables, d.respond_to?(:a), d.method(:a).call]
class E < Proc; def initialize(a) = super; end
er { E.new(1) { } }
class G < Proc; def initialize; end; end
p G.new { :no_super }.call

# a subclass of the subclass, class methods, no block
class H < D
  def self.make(&b) = new(&b)
  def self.plain = Proc.new { :plain }
  def self.own = new { :own }
  def extra = 42
end
h = H.make { |v| v }
p [h.class, H.superclass, H.ancestors.take(4), h.kind_of?(D), h.extra, H.plain.class, H.plain.call, H.own.class]
er { H.make }
er { def yo = C.new(&nil); yo }
er { def yb = C.new; yb { 1 } }

# a Proc passed with &
pr = proc { |a, b| [a, b] }
x = C.new(&pr)
p [x.class, x.equal?(pr), x == pr, x.call([1, 2]), x.lambda?]
y = C.new(&->(a) { a })
p [y.class, y.lambda?, y.arity]
p [Proc.new(&x).class, Proc.new(&x) == x, C.new(&x).equal?(x), proc(&x).class, proc(&x) == x, H.new(&x).class, H.new(&x) == x]
def id(&b) = b
p [id(&c).equal?(c), c.to_proc.equal?(c), Proc.new(&pr).equal?(pr)]
up = C.new(&:upcase)
p [up.class, up.call("a")]

# dup, clone, ==, hash
c.instance_variable_set(:@z, [1])
def c.foo = :foo
p [c.dup.class, c.clone.class, c.dup == c, c.dup.equal?(c), c.dup.call]
p [c.dup.instance_variable_get(:@z), c.clone.instance_variables, c.clone.foo, c.dup.respond_to?(:foo)]
keys = { c => 1 }
p [keys[c], keys[c.dup], c.hash == c.dup.hash, keys[C.new { :ok }], [c].include?(c.dup)]
c.freeze
p [c.frozen?, c.dup.frozen?, c.clone.frozen?, c.call]
er { c.instance_variable_set(:@q, 1) }
class I < Proc
  attr_reader :copied
  def initialize_copy(o)
    super
    @copied = o.class
  end
end
i = I.new { :i }
p [i.copied, i.dup.copied, i.clone.copied, i.dup.call]

class L < Proc
  attr_reader :v
  def initialize_dup(o) = (super; @v = :dup)
  def initialize_clone(o) = (super; @v = :clone)
end
l = L.new { :l }
p [l.dup.v, l.clone.v, l.dup.call]
er { l.clone(freeze: true) }

# curry, composition, instance_exec, define_method
m = C.new { |a, b, c| [a, b, c] }
p [m.curry[1][2][3], m.curry.class, m.arity]
p [(c >> ->(v) { [v] }).call, (c >> ->(v) { v }).class, (C.new { |v| v } << -> { 2 }).call, (proc { 1 } >> c).class]
p Object.new.instance_exec(&C.new { self.class })
K = Class.new { define_method(:m, &C.new { |v| [v, self.class == K] }) }
p K.new.m(3)
p [[1, 2].map(&C.new { |v| v * 2 }), (case 1 when C.new { |v| v == 1 } then :hit end)]
def mk = C.new { return 1 }
er { mk.call }
p C.new { |v| next v + 1 }.call(1)

# inspect and == of the program
class J < Proc
  def inspect = "J!"
  def ==(o) = true
end
p J.new { }, [J.new { }], J.new { } == 1
puts text("#{J.new { }}")[/#<J:/]

# the shape of the gem declarative: Variables::Proc
module Declarative
  class Variables
    class Proc < ::Proc
    end

    def self.merge(defaults, overrides)
      defaults = defaults.merge({})
      overrides.each do |k, v|
        if v.is_a?(Variables::Proc)
          defaults[k] = v.( defaults[k] )
        else
          defaults[k] = v
        end
      end
      defaults
    end

    def self.Merge(merged_hash)
      Variables::Proc.new do |original|
        (original || {}).merge( merged_hash )
      end
    end

    def self.Append(appended_array)
      Variables::Proc.new do |original|
        (original || []) + appended_array
      end
    end
  end
end
V = Declarative::Variables
p V.Append([1]).class
p V.merge({ a: [0], h: { x: 1 } }, { a: V.Append([1]), h: V.Merge(y: 2), n: V.Append([2]), s: 3 })

# many instances across collections and threads
all = Array.new(300) { |n| z = D.new(n) { n }; z.instance_variable_set(:@s, "s#{n}"); n.even? ? z : z.dup }
GC.start
p all.each_with_index.all? { |z, n| z.class == D && z.a == [n] && z.instance_variable_get(:@s) == "s#{n}" && z.call == [:own, n] }
p Array.new(4) { |t| Thread.new { Array.new(100) { |n| V.Append([t, n]) }.sum([]) { _1.call([]) }.size } }.map(&:value)

# the hooks of Marshal
class M < Proc
  def _dump(_) = "ok"
  def self._load(s) = new { s }
end
s = Marshal.dump([M.new { }, 1])
p s, Marshal.load(s)[0].call
class N < Proc; def marshal_dump = [1]; end
p Marshal.dump(N.new { })
o = C.new { }
def o._dump(_) = "s"
p Marshal.dump(o)
er { Marshal.dump(Class.new(M).new { }) }

# two plain Procs of one instance
a = Proc.new(&x)
b = proc(&x)
p [a == b, a.eql?(b), { a => 1 }[b], a == x, x == a, a == pr, Proc.new(&x.dup) == a, Proc.new(&H.new(&x)) == a]
a = b = nil
again = Array.new(50) { |n| z = C.new { n }; [z, Proc.new(&z)] }
GC.start
p again.each_with_index.all? { |(z, q), n| Proc.new(&z) == q && q.call == n }

# initialize_copy checks its argument, and an undef of it counts
class Q < Proc; def initialize_copy(o) = super($from); end
q = Q.new { :q }
[1, nil, pr, c, Q.new { }].each { |v| $from = v; er { p q.dup.call }; er { p q.clone.call } }
class R < Proc; def initialize_dup(o) = super(1); end
er { R.new { }.dup }
class S < Proc; def initialize_copy(o) = (freeze; super); end
er { S.new { }.dup }
class T < Proc
  undef initialize_copy
  def initialize_dup(o) = super
  def initialize_clone(o) = super
end
er { T.new { }.dup }
er { T.new { }.clone }
