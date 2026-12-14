module Enumerable
  def walk = [:walk, to_a]
  def twice = map { |e| e }.size * 2
end

class MyA < Array
  def walk = [:mya, super]
end

class MyH < Hash
  def walk = [:myh, super]
  def twice = super + 1
end

p MyA.new([3]).walk
h = MyH.new
h[:b] = 2
p h.walk
p h.twice
p [1].walk
p({ a: 1 }.walk)
