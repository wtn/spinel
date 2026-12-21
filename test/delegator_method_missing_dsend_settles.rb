# A Delegator's `target.__send__(m, *args, &block)` beside a method_missing of
# the program's own and methods Enumerable and Array are given: the analysis
# settles in a few rounds
require "delegate"

module Enumerable
  def sole = size == 1 ? first : raise("not one")
  def pick(k) = first&.[](k)
  def many? = size > 1
end

class Array
  def second = self[1]
end

class Foo
  def a(x) = x + 1
  def many? = true
end

class Ghost
  def method_missing(name, *args) = name.to_s.start_with?("g_") ? [name, args] : super
  def respond_to_missing?(name, priv = false) = name.to_s.start_with?("g_") || super
end

class Box < SimpleDelegator; end

y = Box.new(Ghost.new)
z = Box.new(Foo.new)
p z.a(1), z.many?
p y.g_zip(1)
p [1, 2].second, [3].sole, [[1, 2]].pick(0), [1, 2].many?
