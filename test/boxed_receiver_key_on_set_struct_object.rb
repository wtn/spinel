# key? and has_key? on a boxed receiver that is no Hash: a Set, a Struct, an
# object with no method of the name, a String, nil, a number, a Symbol and
# true raise NoMethodError, directly, through a parameter, through a send
# with a block pass and through a forwarder. A Hash, a Hash subclass, a
# class with its own key? and a class with method_missing are as before.
require "set"
def t = (yield) rescue [$!.class, $!.message]
St = Struct.new(:a, :b)
class Own
  def key?(k) = [:own, k]
  def has_key?(k) = [:ownh, k]
end
class HS < Hash; end
class Plain; end
class MM
  def method_missing(m, *args, &block) = [m, args]
  def respond_to_missing?(*) = true
end
class Fwd
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
  def respond_to_missing?(*) = true
end
def bp(o, m, *a, &b) = o.__send__(m, *a, &b)
def k0(o, k) = o.key?(k)
hs = HS.new; hs[:a] = 1
vals = [{ a: 1 }, { "a" => 1 }, hs, [1, :a], (1..3), (1.0..2.0), ("a".."c"), Set[:a, 1], St.new(1, 2), "s", nil, 5, :a, 1.5, true, Own.new, Plain.new, Thread.current]
p t { MM.new.key?(:a) }, t { k0(MM.new, 1) }
vals.each do |o|
  p [t { o.key?(:a) }, t { o.has_key?(:a) }, t { k0(o, "a") }, t { bp(o, :key?, :a) }, t { bp(o, :has_key?, :a) { 1 } }, t { Fwd.new(o).key?(:a) }]
end
