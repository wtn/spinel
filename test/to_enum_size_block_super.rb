# to_enum with a size block, on a method that passes a block on to super
class Rows
  def times(n) = n.times { |i| yield i }
end
class More < Rows
  def times(n) = super(n + 1) { |i| yield i * 10 }
  def own(n) = to_enum(:times, n) { |k| k + 1 }
end
class Same < Rows
  def times(n, &b) = super(n + 1, &b)
end
class Bare < Rows
  def times(n) = super(n + 1)
end
b = proc { |n| n * 2 }
p More.new.to_enum(:times, 2) { |n| n }.to_a, More.new.to_enum(:times, 2, &b).size
p More.new.own(1).to_a, More.new.own(1).size
p Same.new.to_enum(:times, 2) { |n| n + 7 }.size, Same.new.to_enum(:times, 2) { |n| n }.to_a
p Bare.new.to_enum(:times, 2, &b).size, Bare.new.to_enum(:times, 2) { |n| n }.to_a
