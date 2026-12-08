# A class's own `def self.freeze`, `self.dup`, `self.clone` or
# `self.itself` answers when the class is read out of a boxed value or a
# parameter, beside classes and values that take the builtin method.

class Registry
  def self.freeze = [self]
  def self.dup = [:dup, self]
  def self.clone = [:clone, self]
  def self.itself = [:itself, self]
end

module Box
  def self.itself = :box
end

# an instance method of the same names, in a class nothing builds
class Unbuilt
  def freeze = super
  def dup = 1
  def clone = 2
  def itself = 3
end

[Registry, String, [1]].each { |v| p v.freeze }
[Registry, String, [1]].each { |v| p v.itself }
[Registry, "s", [1]].each { |v| p v.dup }
[Registry, "s", [1]].each { |v| p v.clone }

# with a built instance of such a class
class Chain
  def freeze = :chain
  def itself = :chain_itself
end
[Registry, Integer, Chain.new].each { |v| p v.freeze }
[Registry, Integer, Chain.new].each { |v| p v.itself }

# a class-typed parameter
def frz(k) = k.freeze
def slf(k) = k.itself
p frz(Registry)
p frz(Float)
p Float.frozen?
p slf(Registry)
p slf(Symbol)

# a constant receiver, a module's own, and a Hash value
p Registry.freeze
p Hash.freeze
p Hash.frozen?
h = { a: Registry, b: Range, c: Box }
h.each_value { |v| p v.itself }
p [Registry, Array].map(&:freeze)
