# key? and has_key? on a boxed receiver, directly and through a send with a
# run-time name: a Hash and a program class that defines the name have a
# result, and an Array, a Set, a Range and a class with no such method raise
# NoMethodError.
require "set"
class P; def key?(k) = [:p, k]; end
class Q; end
def k1(o, m, a) = o.__send__(m, a)
def k2(o, m, a) = o.public_send(m, a)
def d(o, a) = o.key?(a)
nm = ("ke" + "y?").to_sym
hk = ("has_ke" + "y?").to_sym
vals = [["bc"], [1, 2], [:a], [1.5], [[1]], Set[1], Set["bc"], (1..3), { "bc" => 1 }, { 1 => 2 }, { a: 1 }, P.new, Q.new, "bc", 5, nil]
vals.each do |o|
  ["bc", 1, :a].each do |a|
    p((k1(o, nm, a) rescue $!.class))
    p((k2(o, hk, a) rescue $!.class))
  end
end
bx = vals[ARGV.size]
p((d(bx, "bc") rescue $!.class))
p((d(vals[1 + ARGV.size], 1) rescue $!.class))
p((d(vals[8 + ARGV.size], "bc") rescue $!.class))
class H < Hash; end
module K; def key?(k) = [:k, k]; end
class WK; include K; end
class HK; def has_key?(k) = [:hk, k]; end
class Sub < HK; end
S1 = Struct.new(:a)
def dh(o, a) = o.has_key?(a)
h = H.new; h["bc"] = 1
vals2 = [h, WK.new, HK.new, Sub.new, S1.new(1), { "bc" => 2 }, [1], { 1 => 1 }, { a: 2 }, {}]
vals2.each do |o|
  ["bc", 1, :a].each do |a|
    p((k1(o, nm, a) rescue $!.class))
    p((k1(o, hk, a) rescue $!.class))
    p((d(o, a) rescue $!.class))
    p((dh(o, a) rescue $!.class))
  end
end
