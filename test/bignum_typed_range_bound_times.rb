# spinel: int64
# A Bignum-typed value that fits an Integer works as a Range bound and as the
# receiver or limit of times, upto and downto
len = 2**64 - 2**64 + 272
four = 2**70 / 2**68
huge = 2**70

p (0...len % 5).to_a, (four..6).to_a, (1..four).sum, (1..four).reduce(:*)
p (0...four).size, (0...four).include?(3), (0..len).step(100).to_a
p (0...len % 10).each_slice(4).to_a, (0..9).each_slice(four).to_a
p (0..20).step(four).to_a, 0.step(10, four).to_a
r = (2...four + 3)
p r.begin, r.end, r.map { |x| x * 2 }

p len.times.first(2), four.times.to_a, four.times.map { |i| i * i }
a = []
x = four.times { |i| a << i }
p a, x

b = []
four.upto(6) { |i| b << i }
2.upto(four) { |i| b << i }
p b, four.upto(6).to_a

c = []
four.downto(2) { |i| c << i }
6.downto(four) { |i| c << i }
p c, four.downto(1).to_a

d = []
3.upto(huge) { |i| d << i; break if i == 5 }
3.downto(huge) { |i| d << i }
1.downto(-huge) { |i| d << i; break if i == -1 }
p d

# an open end converts the same way, and a limit past the word on the far
# side of the walk walks nothing, even from the word's own end
r = (four..)
p r.begin, r.end, r.first(2), (..four).include?(3), [1, 2, 3, 4, 5, 6][four..]
e = []
(-9223372036854775807 - 1).upto(-huge) { |i| e << i }
9223372036854775807.downto(huge) { |i| e << i }
3.downto(huge) { |i| e << i }
p e

# a Bignum-typed slot that holds nil (an ivar read before it is set) is nil
# as a limit, a receiver, a Range bound and an argument
class Lim
  def set = @l = huge_four
  def huge_four = 2**70 / 2**68
  def up = (a = []; 3.upto(@l) { |i| a << i; break if i == 5 }; a)
  def down = (a = []; 6.downto(@l) { |i| a << i }; a)
  def up_e = 3.upto(@l).first(2)
  def down_e = 6.downto(@l).first(2)
  def tms = (a = []; @l.times { |i| a << i }; a)
  def tms_e = @l.times.to_a
  def recv_up = (a = []; @l.upto(6) { |i| a << i }; a)
  def recv_down = (a = []; @l.downto(2) { |i| a << i }; a)
  def r_end = (0...@l).first(2)
  def r_begin = (@l..6).to_a
  def slice = [1, 2, 3, 4, 5, 6][@l..]
  def each_slice = (0..9).each_slice(@l).to_a
end
k = Lim.new
ms = %i[up down up_e down_e tms tms_e recv_up recv_down r_end r_begin slice each_slice]
ms.each do |m|
  p k.send(m)
rescue => e
  p [m, e.class, e.message]
end
k.set
ms.each { |m| p k.send(m) }

# a Float limit at the word's end stops the walk there, and a Range's end
# runs before its begin's conversion raises
m = -(2**70 / 128)
f = []
m.downto(-9223372036854775808.0) { |i| f << i }
(9223372036854775806).upto(9223372036854775807.0) { |i| f << i; break if f.size == 3 }
3.upto(5.5) { |i| f << i }
p f
x = 0
begin
  huge..(x = 1)
rescue RangeError
end
p x
