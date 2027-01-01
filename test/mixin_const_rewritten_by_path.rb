# a mixin of a constant given its module by `::X = m`, `Object::X = m`, const_set, `||=` or `&&=` after another value
module M; def hi = "M"; end
module N; def hi = "N"; end
class Base; def base = "base"; end
class Other; def base = "other"; end

PATH = 3
Object::PATH = M
ROOT = N
::ROOT = M
SET = 3
Object.const_set(:SET, M)
STR = nil
Object.const_set("STR", N)
OR_NEW ||= M
OR_NIL = nil
OR_NIL ||= M
OR_FALSE = false
Object::OR_FALSE ||= M
OR_KEPT = N
OR_KEPT ||= M
AND = M
AND &&= N
CHAIN = nil
CHAIN ||= N
CHAIN &&= M
CHAIN ||= N
LINK = 3
::LINK = PATH

class A; include PATH; end
class B; include ROOT; end
class C; include SET; end
class D; include STR; end
class E; include OR_NEW; end
class F; include OR_NIL; end
class G; include OR_FALSE; end
class H; include OR_KEPT; end
class I; include AND; end
class J; include CHAIN; end
class K; include LINK; end
[A, B, C, D, E, F, G, H, I, J, K].each do |k|
  puts "#{k} #{k.include?(M)} #{k.include?(N)} #{k.new.hi} #{k.new.is_a?(M)}"
end
p A.include?(PATH), A.ancestors.first(2), M === B.new

class Ext; extend ROOT; end
p Ext.hi, Ext.is_a?(M)
class Pre
  prepend OR_NIL
  def hi = "own"
end
p Pre.new.hi

KLASS = 3
::KLASS = Base
KLASS2 = nil
KLASS2 ||= Other
class Sub < KLASS; end
class Sub2 < KLASS2; end
p Sub.new.base, Sub.superclass, Sub2.new.base, Sub2.superclass

NUM = 3
NUM ||= M
KEPT = 4
Object::KEPT ||= M
begin
  class Bad; include NUM; end
rescue TypeError => e
  p e.message
end
begin
  class Bad2; include KEPT; end
rescue TypeError => e
  p e.message
end

module Outer
  INNER = 3
end
Outer::INNER2 = M
class InOuter; include Outer::INNER2; end
p InOuter.new.hi

# `||=` and `&&=` that do not write leave the constant as it is in other uses than include
module Cw; def hi = :cw; def self.sm = :sm; end
NUM = 3
NUM ||= Cw
p((NUM.sm rescue :nosm), NUM)
NUM2 = 3
::NUM2 ||= Cw
p((NUM2.sm rescue :nosm), (NUM2.instance_method(:hi).owner rescue $!.class))
NONE = [nil][0]
NONE &&= Cw
p((NONE.sm rescue :nosm), NONE)
module Had; end
Had ||= nil
Had ||= Cw
module Had; def more = 2; end
p Cw.instance_methods(false).size
GOT ||= Cw
module Holds; COPY = GOT; end
p Holds::COPY.sm, GOT.sm, Holds::COPY
# a superclass from a constant whose first value only the run tells
class RunBase; end
RunFirst = [nil, 1][ARGV.size]
RunFirst ||= RunBase
class RunSub < RunFirst; def own = :own; end
p RunSub.new.own, RunFirst
