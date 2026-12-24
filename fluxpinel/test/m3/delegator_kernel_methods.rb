# A delegator is no Object: a top-level method is not its own, and a method of Kernel goes to the target first
require "delegate"
def topdef(*a) = [:top, a.size]
class Tgt; def foo = :foo; private def hid = :hid; end
class Dl < SimpleDelegator
  def own = topdef(1)
  def viasend = send(:topdef)
  def callfoo = foo
  def pt = puts("inside")
  def sl = sleep(0)
  def rs = raise("r")
  def lp = loop { break 5 }
  def ct = catch(:x) { throw :x, 1 }
  def int = Integer("5")
  def const = String
  def mm(n, *a) = method_missing(n, *a)
end
def try(l)
  puts "#{l} #{yield.inspect}"
rescue StandardError => e
  puts "#{l} #{e.class}: #{e.message.sub(/0x\h+/, "")}"
end
d = Dl.new(Tgt.new)
%i[own viasend callfoo pt sl rs lp ct int const topdef hid nope].each { |m| try(m) { d.__send__(m) } }
try("mm sleep") { d.mm(:sleep, 0) }
try("mm raise") { d.mm(:raise, "zz") }
try("mm foo") { d.mm(:foo) }
try("mm topdef") { d.mm(:topdef) }
try("puts") { d.puts "out" }
%i[topdef foo hid puts format].each { |m| p [m, d.respond_to?(m), d.respond_to?(m, true)] }
t = Tgt.new
def t.topdef(*) = :mine
def t.puts(*) = :mine2
p Dl.new(t).own, Dl.new(t).puts
p Delegator.superclass, d.is_a?(Object)
class Early < SimpleDelegator
  def initialize(o)
    @early = [to_s.start_with?("#<Early"), inspect.start_with?("#<Early")]
    super
  end
  attr_reader :early
end
p Early.new("z").early, Early.new("z")
k = Class.new(DelegateClass(Tgt)) { def initialize = super(Tgt.new); def z = topdef; def y = foo }
p k.new.y
try("dc") { k.new.z.then { 1 } }
s = SimpleDelegator.new("bob")
puts s, "#{s}", [s, 1].join(",")
p s, s == "bob", s.size, s =~ /o/, s !~ /z/, s.respond_to?(:=~), SimpleDelegator.new(1).respond_to?(:=~), s.dup, s.frozen?
class Sized < SimpleDelegator
  include Comparable
  def <=>(o) = size <=> o.size
end
a = Sized.new([1])
b = Sized.new([1, 2])
p a < b, a > b, a.clamp(b, b).size, a.between?(a, b), a == Sized.new([3])
def a.extra = 1
p a.singleton_methods, b.singleton_methods, DelegateClass(Array).new([1]).singleton_methods
class Listed < SimpleDelegator
  include Enumerable
  def each(&) = __getobj__.each(&)
end
p Listed.new([3, 1]).sort, Listed.new([3, 1]).map { |x| x + 1 }, Listed.new([3, 1]).include?(1)
