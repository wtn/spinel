# The classes a method makes with Class.new(base) of a base made in the same call carry what the base
# and the middle classes define: define_method, Comparable and a class's own methods reach the
# instances of the last class through the chain, and each call of the method makes its own chain.
module Mk; def mk = :mk; end
def build
  base = Class.new do
    include Mk
    def cv = :cv
    attr_accessor :v
    def initialize(v = 0) = @v = v
    include Comparable
    def <=>(o) = v <=> o.v
    define_method(:dm) { :base_dm }
  end
  mid = Class.new(base) do
    define_method(:dm2) { [:mid, dm] }
    def self.sing = :mid_sing
  end
  leaf = Class.new(mid) do
    def self.sing2 = [:leaf, sing]
  end
  [base, mid, leaf]
end
base, mid, leaf = build
base2, mid2, leaf2 = build
$n = 0
def t; $n += 1; puts "#{$n}: #{(yield).inspect}"; rescue Exception => e; puts "#{$n}: ERR #{e.class}"; end
x = leaf.new(1); y = leaf.new(2)
t { x.cv }
t { x.dm }
t { x.dm2 }
t { leaf.sing }
t { leaf.sing2 }
t { x < y }
t { [y, x].min.v }
t { x.between?(x, y) }
t { x.respond_to?(:dm) }
t { x.nope }
t { leaf.new(3).v }
t { leaf.allocate.class == leaf }
t { x.class == leaf }
t { x.class.superclass.superclass == base }
t { x.class.ancestors.first(3) == [leaf, mid, base] }
t { leaf2.new(1) == leaf.new(1) }
t { x.is_a?(Comparable) }
t { x.public_send(:dm) }
t { x.send(:cv) }
t { leaf.name }
t { leaf.to_s.start_with?("#<Class:0x") }
t { leaf.instance_of?(Class) }
t { leaf.class }
t { Class === leaf }
t { leaf.frozen? }
t { leaf.freeze; leaf.frozen? }
t { mid.frozen? }

