# A == the program gives Class or Module answers for a class held in a
# variable, an argument or a container, once its def has run.
def same(a, b) = a == b
def check(k)
  p k == 1, k != 1, same(k, 1), same(1, k), k == nil, k == k
  p [k].include?(1), [k].index(1), [k, k].count(1), [k] == [1], [k].any?(1), [k, 2].grep(1).size
  p((case k when 1 then :one else :other end), { a: k } == { a: 1 })
end

class Plain; end
class Own
  def self.==(o) = o == 5
end
klass = [Integer, String][ARGV.size]
plain = [Plain, String][ARGV.size]
mod = [Kernel, Comparable][ARGV.size]
own = [Own, String][ARGV.size]
check(klass)

class Class
  def ==(o) = o == 1 || super
end
check(klass)
check(plain)
check(mod)
p own == 5, own == 1, klass == String, klass == "Integer"

class Module
  def ==(o) = o == 2 || equal?(o)
end
p mod == 2, mod == 1, mod == mod, klass == 2, klass == 1, klass == 3, klass == klass
