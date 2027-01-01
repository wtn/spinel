# The ivars of a singleton method of main are the main object's own.
def self.set(x) = (@v = x)
def self.get = @v
def self.memo = (@list ||= [])

p get
set(4)
p get, @v
set("s")
p get, @v
memo << 1
memo << "b"
p memo, @list

class << self
  def count = (@n = (@n || 0) + 1)
  def pair(a, b)
    @a, @b = a, b
    [@a, @b]
  end
  def text = "n is #{@n}"
end
count
count
p @n, text
p pair(1, nil), @a, @b
@n = 7
p count, [1, 2].map { |i| i + count }

define_singleton_method(:half) { @n / 2.0 }
p half

def plain = [@n, @v]
p plain
class Other
  def read = @n
end
p Other.new.read
p instance_variables.sort, defined?(@n), defined?(@none)
p instance_eval { @n }

m = method(:count)
p m.call, @n
def self.drop = remove_instance_variable(:@n)
p drop, @n, count
