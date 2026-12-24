# A method that mixes a module into a class with subclasses
module Two
  def two = [:m, (super rescue :none)]
  def tell = "told by #{self.class}"
end

class P
  def go = respond_to?(:two) ? two : :none
end
class K1 < P
  def two = [:k, (super rescue :none)]
end
K2 = Class.new(P)
class K3 < K1; end

def mix = P.include(Two)
old = K1.new
def look(o) = p([o.class.include?(Two), o.is_a?(Two), o.respond_to?(:tell), o.go, (o.tell rescue :none)])
[old, K2.new, K3.new, P.new].each { |o| look(o) }
p K2.ancestors.include?(Two), K3.method_defined?(:tell), K1 < Two
p mix
[old, K2.new, K3.new, P.new].each { |o| look(o) }
p K3.ancestors.first(4), K3.method_defined?(:tell), K1 < Two
mix
p K1.ancestors.count(Two), Two === K2.new

# a prepend, a class method's own include, and a superclass's method behind the module
module Front; def name = "front #{super}"; end
class Q
  def name = "q"
  def self.take = include(Two)
end
class R < Q; def name = "r #{super}"; end
def front = Q.prepend(Front)
p R.new.name, (R.new.tell rescue :none)
front
Q.take
p R.new.name, R.new.tell, R.ancestors.first(4)
