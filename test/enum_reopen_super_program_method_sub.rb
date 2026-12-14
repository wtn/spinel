module Enumerable
  def tag(label) = [label, to_a]
end

class Array
  def tag(label) = super("array #{label}")
end

class Sub < Array; end

class Bag
  include Enumerable
  def each
    yield 1
    yield 2
  end
end

p [4].tag("x")
p Sub.new([7]).tag("z")
p Bag.new.tag("w")
