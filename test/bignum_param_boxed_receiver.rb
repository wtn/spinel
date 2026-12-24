# spinel: int64
# A method reached through a boxed receiver keeps its arm when another call
# types a parameter Bignum, and the Integer of this call is promoted.
class A
  def f(x) = x
  def g(x:) = x
  def two(x, y) = [x, y]
  def opt(x, y = 1) = x
end
class B < A
  def f(x) = x
  def both = [f(3), f(may(0))]
end
def may(i) = i > 0 ? i : nil
big = 2**70
a = A.new
p a.f(big), a.g(x: big), a.two(big, big), a.opt(big)
b = [a, 1][0]
p b.f(5), b.g(x: 6), b.send(:f, 7), b.two(8, 9), b.opt(10)
p b.f(may(0)), b.g(x: may(0)), b.f(may(11)), b.two(may(12), may(0))
n = may(0)
p b.f(n), b.g(x: n), b.two(n, 13), b.f(nil)
s = ARGV.size + 1
p b.f(s), b.two(s, s)
x = [B.new, A.new][ARGV.size]
p x.f(14), x.f(n)
c = ARGV.empty? ? B.new : A.new
p c.f(15), c.both
z = (0...300).map { |i| b.two(i, i + 1) }
200.times { |i| "z#{i}" * 3 }
p z.each_with_index.count { |v, i| v == [i, i + 1] }
