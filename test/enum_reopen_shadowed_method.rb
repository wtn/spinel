module Enumerable
  def tagged = map { |x| [x, :enum] }
  def indexed = each_with_index.map { |x, i| [i, x] }
end

class Array
  def tagged = [:array]
end

class Hash
  def indexed = [:hash]
end

class Range
  def tagged = [:range]
  def indexed = [:range_indexed]
end

p [1].tagged
p({ a: 1 }.tagged)
p (1..2).tagged
p [1].indexed
p({ a: 1 }.indexed)
p (1..2).indexed
