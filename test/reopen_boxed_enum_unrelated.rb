# A reopening whose statements concern other methods does not add the name: the
# calls ahead of the reopening that does keep the builtin's method.
module Other
  def third = 3
end
def helper(n) = n + 1
class Enumerator
  def other = :other
  private :other
  include Other
  alias second next
  p helper(1)
end
class Random
  def other = :other
  private :other
end
def size_of(x) = p(x.size)
def rand_of(x) = p(x.rand(1))
def through(x) = size_of(x)
size_of([[1, 2].each, 2][ARGV.size])
through([[1, 2].each, 2][ARGV.size])
rand_of([Random.new(4), 2][ARGV.size])
class Enumerator
  def size = 99
end
class Random
  public def rand(n) = :rand
end
x = [[1, 2].each, 2][ARGV.size]
p x.size
p [Random.new(4), 2][ARGV.size].rand(1)
