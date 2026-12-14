module Enumerable
  def index_with(default = nil)
    h = {}
    each { |e| h[e] = block_given? ? yield(e) : default }
    h
  end
end

class Array
  def index_with(d = nil, &b) = d ? super : [:own]
end

class Bag
  include Enumerable
  def each
    yield 1
    yield 2
  end
end

p [1, 2].index_with(0)
p [1, 2].index_with
p [3].index_with(5) { |e| e * 2 }
p Bag.new.index_with(9)
