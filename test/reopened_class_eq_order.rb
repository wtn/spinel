# A class written by name asks the program's Class#== from where its def has
# run, as a class in a variable does; a == of its own != keeps its answer.
class Q; end
class N; def self.!=(other) = :ne; end
def known(k)
  p [Q == Q, Q != Q, Q == 1, Q != 1, Integer == 1, Integer == Integer, N != 1, k == 1, k == k]
end

k = [Integer, String][ARGV.size]
known(k)
class Class
  def ==(other) = other == 1
end
known(k)
p [k].include?(1), N == 1, (Q == 1 ? :one : :other)

# A Module#== beside it, and a class with a == of its own.
class Own; def self.==(other) = other == 5; end
S1 = Class.new(Q)
def both = p([Q == Q, S1 == S1, S1 == 1, S1 != S1, Kernel == 2, Kernel == Kernel, Own == 5, Own == 1])
both
class Module
  def ==(other) = other == 2
end
both
