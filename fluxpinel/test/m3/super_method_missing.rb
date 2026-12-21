# a super that finds no method calls method_missing, with the arguments and the block of the super
def t; p yield; rescue Exception => e; puts "#{e.class}: #{e.message}"; end
class B
  def method_missing(n, *a, **k, &b) = n.start_with?("x") ? super : [n, a, k, b&.call(1)]
  def respond_to_missing?(*) = true
end
class C < B
  def plain(a) = super
  def blk(a, &b) = super(a, &b)
  def lit(a, **o) = super(a, **o) { |t| t + 1 }
  def zsup(a, k: 2) = super
  def xmiss(a) = super
  def xblk(a, &b) = super(a, &b)
  def self.method_missing(n, *a, &b) = [:cls, n, a, b&.call]
  def self.make(a, &b) = super(a, &b)
  def hash = super
  define_method(:dm) { |a| super(a) }
  alias other plain
end
c = C.new
t { c.plain(1) }
t { c.blk(1) { 5 } }
t { c.lit(1, z: 3) }
t { c.zsup(1) }
t { c.zsup(1, k: 9) { 7 } }
t { c.xmiss(1) }
t { c.xblk(1) { 2 } }
t { C.make(1) { 2 } }
t { c.dm(4) }
t { c.other(4) }
t { begin; c.xmiss(1); rescue NoMethodError => e; [e.name, e.args, e.receiver.equal?(c)]; end }
# an undef between the method and the one it hid
class D < B; def gone(a) = [:gone, a]; end
class E < D; undef_method :gone; end
class F < E; def gone(a) = super; end
t { F.new.gone(1) }
# a method of a module, and a singleton method
module M; def mod(a) = super; end
class G < B; include M; end
t { G.new.mod(1) }
o = B.new
def o.sing(a) = super
t { o.sing(1) }
# without a method_missing
class N; def n(a, &b) = super(a, &b); def m(a) = super; end
t { N.new.n(1) { 2 } }
t { N.new.m(1) }
# Array and Exception subclasses
class A < Array; def method_missing(n, *a, &b) = [n, a, b&.call]; def foo(x, &b) = super(x, &b); end
t { A.new.foo(1) { 2 } }
class X < StandardError; def method_missing(n, *a) = [n, a]; def foo(x) = super; end
t { X.new.foo(1) }
class BO < BasicObject; def method_missing(n, *a, &b) = [n, a, b && b.call]; def foo(x, &b) = super(x, &b); def puts(x) = super; end
t { BO.new.foo(1) { 2 } }
t { BO.new.puts(1) }
