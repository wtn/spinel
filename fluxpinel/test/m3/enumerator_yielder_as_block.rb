# An Enumerator::Yielder as a block argument, its to_proc, and its class.
class Tree
  def initialize(*kids)
    @kids = kids
  end

  def each(&b)
    @kids.each { |k| k.is_a?(Tree) ? k.each(&b) : b.call(k) }
    self
  end

  def pairs
    @kids.each_with_index { |k, i| yield k, i }
  end
end

def forward(&b)
  [1, 2].each(&b)
end

def describe(&b)
  [b.class, b.lambda?, b.arity, b.parameters]
end

def gen(&b)
  Enumerator.new(&b)
end

tree = Tree.new(1, Tree.new(2, 3), 4)
p gen { |y| tree.each(&y) }.to_a
p gen { |y| tree.each(&y) }.next
p gen { |y| [1, 2].each(&y); y << 3 }.map { |x| x * 2 }
p gen { |y| (1..).each(&y) }.lazy.select(&:even?).first(2)
p gen { |y| 3.times(&y) }.to_a
p gen { |y| forward(&y) }.to_a
p gen { |y| gen { |z| [1, 2].each(&z) }.each(&y) }.to_a

# several values make one step, and an Array is one value
p gen { |y| Tree.new(:a, :b).pairs(&y) }.to_a
gen { |y| Tree.new(:a, :b).pairs(&y) }.each { |*x| p x }
gen { |y| [[1, 2], [3]].each(&y) }.each { |*x| p x }
p gen { |y| { a: 1, b: 2 }.each(&y) }.to_a

# the Proc of to_proc
gen { |y| p describe(&y); y << 1 }.to_a
p(gen { |y| b = y.to_proc; b.call(1); b.(2, 3); b[4] }.to_a)
gen do |y|
  begin
    y.to_proc(1)
  rescue ArgumentError => e
    puts e.message
  end
  y << 1
end.to_a

# a break of the consumer
p gen { |y| [1, 2, 3].each(&y); raise "not reached" }.each { |x| break x if x == 2 }

# the class
p Enumerator::Yielder, Enumerator::Yielder.superclass
gen do |y|
  p y.class, y.is_a?(Enumerator::Yielder)
  case y
  when Enumerator::Yielder then puts "yielder"
  end
  y << 1
end.to_a
p Enumerator::Yielder === 1

class Enumerator::Yielder
  def twice(x)
    self << x << x
  end
end
p gen { |y| y.twice(4) }.to_a
