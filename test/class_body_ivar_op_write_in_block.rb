# `@v ||= x`, `@v += x` and `@v &&= x` of a class body's own ivar, in a block
# of the body or as a call's receiver, write the class's ivar.
class A
  class << self; attr_reader :list, :sum, :last, :names, :text, :nested, :table; end

  [1, 2].each { |i| (@list ||= []) << i }

  @sum = 10
  3.times { |i| @sum += i }

  @last = 0
  [5, 6].each { |i| @last &&= i }

  { a: 1, b: 2 }.each { |k, v| (@table ||= {})[k] = v }

  [1, 2].each { |i| [3, 4].each { |j| (@nested ||= []) << i * j } }

  (@text ||= +"") << "ab"
  (@text ||= +"") << "cd"

  @names = nil
  (@names ||= []).push(:x)
  (@names ||= []) << :y
end

p A.list, A.sum, A.last, A.names, A.text, A.nested, A.table
p @list, @text

module M
  def self.seen = @seen
  add = proc { |x| (@seen ||= []) << x }
  add.call("p")
  add.call("q")
  p([7, 8].map { |x| @max ||= x })
end
p M.seen

class Base
  def self.count = @count
  @count = 1
  [1, 2].each { @count += 1 }
end

class Sub < Base
  [1].each { @count ||= 40 }
  2.times { @count += 1 }
end
p Base.count, Sub.count

# (an ivar of a Struct's class is nil until its first write, as in another class)
class Point < Struct.new(:x)
  p @seen
  @seen || @seen = 5
  [1, 2].each { |i| @first ||= i }
  [1.5, 2.5].each { |f| @low ||= f }
  def self.r = [@seen, @first, @low]
end
p Point.r, Point.new(3).x

# (a constant that holds one of several classes, whose reader can give nil)
class Low < Struct.new(:x)
  @rank = 1
  def self.rank = @rank
end

class High
  def self.rank = @rank
  def self.up = @rank = 2
end
Pick = ARGV.empty? ? High : Low
p Pick.rank
High.up
r = Pick.rank
p r
