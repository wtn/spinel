module Enumerable
  def tagged = map { |x| [x, :enum] }
  def indexed = each_with_index.map { |x, i| [i, x] }
end

class Array
  def tagged = [:array]
end

class Bag
  include Enumerable

  def initialize(*xs) = @xs = xs
  def each(&b) = @xs.each(&b)
end

class Shadow
  include Enumerable

  def initialize(*xs) = @xs = xs
  def each(&b) = @xs.each(&b)
  def tagged = [:shadow]
end

p [1].tagged
p [1].indexed
p Bag.new(1, 2).tagged
p Bag.new(3).indexed
p Shadow.new(1).tagged
p Shadow.new(4).indexed
