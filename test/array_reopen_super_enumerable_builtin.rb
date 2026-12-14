class Array
  def sum(*) = [:sum, super]
  def partition(&b) = [:partition, super]
  def first(*a) = [:first, super]
  def take(n) = [:take, super(n)]
  def drop(n) = [:drop, super]
end

p [1, 2].sum
p [1, 2].sum(10)
p [1, 2].sum { |x| x * 2 }
p [1, 2, 3].partition { |x| x > 1 }
p [1, 2, 3].first
p [1, 2, 3].first(2)
p [1, 2, 3].take(1)
p [1, 2, 3].drop(2)
