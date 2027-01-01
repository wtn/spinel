# A builtin class and one of its ancestors, both reopened with one method: super and a call ahead of the class's own
# def reach the ancestor's.
def two = 9
def call_two(x) = x.two

def try(x)
  p call_two(x)
rescue NoMethodError => e
  puts e.message
end

class Numeric
  def two = [self, 1]
end
module Comparable
  def two = [self, :c]
  def twice(a, k: 2) = [a] * k
end
class StandardError
  def two = [message, 1]
end
class Exception
  def two = [message, 0]
end
try(3)
try("a")
try(KeyError.new("k"))

class Integer
  def two = 2
end
class String
  def two = [super, 2]
  def twice(a, k: 2) = super + [:s]
end
class KeyError
  def two = [super, 2]
end
try(3)
try("a")
try(KeyError.new("k"))
p "a".twice(1), "a".twice(1, k: 3)

class Array
  def sums = [super, size]
end
class Hash
  def sums = [super, size]
end
module Enumerable
  def sums = map { |v| v }
end
p [1, 2].sums, { a: 1 }.sums, (1..3).sums

# a later version of the ancestor's method
class StandardError
  def two = [message, 5]
end
try(KeyError.new("k"))

# no def has run
def call_late(x) = x.late

def try_late(x)
  p call_late(x)
rescue NoMethodError => e
  puts e.message
end
try_late([1])
module Enumerable
  def late = :enum
end
try_late([1])
class Array
  def late = [super, :array]
end
try_late([1])
