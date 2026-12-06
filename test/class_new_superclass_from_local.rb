# Class.new(base) where base is a local the one write of which is a statement ahead of the call: the
# superclass is that class, at the top level (one class, as a constant alias is) and in a method, where
# each call of the method makes a class of its own for each Class.new. The classes of one call relate
# to each other as CRuby's do (superclass, ancestors, is_a?, ===, <, <=, <=>, subclasses, hash keys),
# and not to those of another call of the method.
anonymous = Class.new { def hi = "anon" }
named = Class.new(anonymous) { def self.name = "Named" }
p named.name, named.new.hi, named.superclass == anonymous, named.new.is_a?(anonymous), named < anonymous

module Mk; def mk = :mk; end
module Cm; def cm = :cm; end
def build(tag)
  base = Class.new do
    include Mk
    extend Cm
    def hi = "base-#{self.class.tag_of}"
    def self.tag_of = :base
    def who = :base_who
  end
  mid = Class.new(base) do
    def hi = "mid>" + super
    def self.tag_of = :mid
  end
  leaf = Class.new(mid) do
    def hi = "leaf>" + super
    def who = [:leaf, super]
  end
  [base, mid, leaf]
end

a = build(1)
b = build(2)
base, mid, leaf = a
base2, mid2, leaf2 = b
o = leaf.new
$n = 0
def t; $n += 1; puts "#{$n}: #{(yield).inspect}"; rescue Exception => e; puts "#{$n}: ERR #{e.class}"; end
t { o.hi }
t { o.who }
t { leaf.tag_of }
t { leaf.cm }
t { o.mk }
t { o.is_a?(leaf) }
t { o.is_a?(mid) }
t { o.is_a?(base) }
t { o.is_a?(mid2) }
t { o.is_a?(base2) }
t { o.is_a?(Mk) }
t { o.is_a?(Object) }
t { base === o }
t { mid === o }
t { mid2 === o }
t { leaf === mid.new }
t { o.instance_of?(leaf) }
t { o.instance_of?(mid) }
t { o.kind_of?(base) }
t { leaf < mid }
t { leaf < base }
t { leaf <= leaf }
t { mid < leaf }
t { base > leaf }
t { leaf <=> mid }
t { mid <=> leaf }
t { leaf <=> mid2 }
t { leaf.superclass == mid }
t { leaf.superclass == mid2 }
t { mid.superclass == base }
t { base.superclass == Object }
t { leaf.ancestors.take(3) == [leaf, mid, base] }
t { leaf.ancestors.include?(Mk) }
t { leaf.ancestors.include?(mid2) }
t { leaf.ancestors.size }
t { leaf == leaf2 }
t { leaf.equal?(leaf) }
t { leaf.hash == leaf.hash }
t { leaf.hash == leaf2.hash }
t { leaf.include?(Mk) }
t { leaf.method_defined?(:hi) }
t { leaf.method_defined?(:mk) }
t { leaf.method_defined?(:nope) }
t { leaf.respond_to?(:tag_of) }
t { leaf.respond_to?(:cm) }
t { leaf.respond_to?(:nope) }
h = {leaf => 1, leaf2 => 2, mid => 3}
t { [h[leaf], h[leaf2], h[mid], h.size] }
t { case o when leaf2 then :leaf2 when mid then :mid else :none end }
t { [leaf, leaf2, mid].map { |k| k.superclass == (k == leaf ? mid : k == leaf2 ? mid2 : base) } }
t { [leaf.subclasses.size, mid.subclasses.size, base.subclasses.size] }

