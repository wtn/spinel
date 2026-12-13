# a Bignum-typed value small enough for a word (2**64 - 2**64 + 5,
# 2**70 / 2**68) compared with an Integer: case/when, a pattern, and the
# Array searches by == match the Integer of its value
five = 2**64 - 2**64 + 5
four = 2**70 / 2**68
big = 2**64
n = 5
p (case five when 5 then "hit" else "miss" end), [5, 1].count(five), five.eql?(5)
p four, (case four when 3 then :a when 4 then :b else :c end), (case big when 5 then :x else :y end)
p (case n when five then :hit else :miss end), (case five when 4, 5 then :hit else :miss end)
r1 = case five
  in 5 then :hit
  else :miss
  end
r2 = case 5
  in ^five then :hit
  else :miss
  end
r3 = case four
  in 3 | 4 then :hit
  else :miss
  end
p r1, r2, r3
p [5, 1].include?(five), [1, 5].index(five), [3, 5].rindex(five), [5, 1].count(big)
p [5, 1].delete(five), [5, 1].delete(big), [1.0, 5.0].count(five), [1.0, 5.0].include?(five), [1.0, 5.0].index(five)
p [five, big].count(5), [five, big].include?(5), [five, big].index(5), [five, big].delete(5)
h = { 5 => :a, 4 => :b }
p h.key?(five), h[five], h.key?(four), { a: 5 }.value?(five), { a: 5 }.key(five)
p [5, five, 5, 1].uniq, [5, 1, 4] - [five, four], [5, 1, 4] & [five], [five, 1, big, -3].sort
p [five] == [5], five != 5, 5 != five, (5 === five), (4..6) === five
a = [5, 1, 5]
a.delete(five)
p a
f = [1.0, 2.0**70, 5.0, 2.0**70]
p f.count(big * 64), f.count(five), f.count(2**70 + 1), f.any?(big * 64), f.none?(five), [1, 5].any?(five), [1, 5].all?(big)
m3 = 2**64 - 2**64 - 3
z = 2**64 - 2**64
d = [1.5, -3.0, 0.0, -0.0]
p d.count(m3), d.index(m3), d.include?(z), d.delete(m3), d.delete(z), d
d = [1.5, -3.0, 2.0**70]
p d.delete(m3) { :none }, d.delete(big * 64) { :none }, d.delete(big * 64 + 1) { :none }, d.delete(2**64 - 2**64 + 7), d
sh = {"a" => 0, "b" => 5}
p sh.value?(big * 64), sh.value?(five), sh.has_value?(five), sh.key(five)
class Box
  attr_reader :n
  def initialize = (@n = big_or_nil)
  def big_or_nil = (2**100 if false)
end
nb = Box.new.n
ga = [1, 2]
ga[4] = 5
gf = [1.5]
gf[2] = 2.5
p ga.count(nb), gf.count(nb), ga.count(five)
p ga.delete(nb), ga, gf.delete(nb), gf
