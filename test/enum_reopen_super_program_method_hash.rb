module Enumerable
  def tag(label) = [label, to_a]
end

class Hash
  def tag(label) = label.empty? ? [] : super("hash #{label}")
end

class Bag
  include Enumerable
  def each
    yield 1
  end
end

p({ a: 1 }.tag("y"))
p({}.tag(""))
p Bag.new.tag("w")
