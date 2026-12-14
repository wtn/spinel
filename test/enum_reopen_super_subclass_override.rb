module Enumerable
  def twice = [:enum, to_a.length]
  def walk = [:walk, to_a]
end

class Array
  def twice = [:arr, super]
end

class Hash
  def twice = [:h, super]
end

class MyA < Array
  def twice = [:mya, super]
end

class MyB < Array
  def twice = [:myb, super]
end

class MyH < Hash
  def twice = [:myh, super]
end

p MyA.new([3]).twice
p [1, 2].twice
p({ a: 1 }.walk)
p MyB.new([1, 2]).twice
h = MyH.new
h[:b] = 2
p h.twice
