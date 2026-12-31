# dup and clone of an immediate value beside methods of the program, and in a deep_dup
class Integer
  def dup = :mine
end
module Kernel
  def deep = clone(freeze: true)
end
class Symbol
  def clone(**o) = [:own, o]
end
def nil.dup = :none
p 1.dup, (2**70).dup, 1.deep, (2**70).deep, :a.clone(freeze: true), :a.deep, nil.dup, nil.clone(freeze: true)
class Rational; undef_method :clone; end
begin
  1r.clone(freeze: true)
rescue NoMethodError => e
  puts e.message
end
h = { a: 1, b: [2.5, nil, { c: 2**70 }] }
def deep_dup(o)
  case o
  when Hash then o.to_h { |k, v| [deep_dup(k), deep_dup(v)] }
  when Array then o.map { |v| deep_dup(v) }
  else o.dup
  end
end
p deep_dup(h) == h, 1.then { _1.clone(freeze: true) }
