# `method(:m)` in a class with a `method` or a method_missing of its own, where m is a top-level def too.
def m = 41

class Route
  def self.method(v) = (@v = v; self)
  def self.v = @v
  method(:m)
end

class Maker
  define_singleton_method(:method) { |n| [n, 1] }
  def self.get = method(:m)
end

class Pair
  def self.method(a, b) = [a, b]
  def self.get = method(:m, 1)
end

class Ghost
  def self.method_missing(n, *a) = [n, a]
  def self.get = method(:m)
end

p Route.v, Maker.get, Pair.get, Ghost.get.call, Ghost.nothing(1)
