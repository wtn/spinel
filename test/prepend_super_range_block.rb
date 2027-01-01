# a module prepended to Range, Integer or Float whose method calls a bare
# super: the method's block reaches the builtin method
$calls = 0

module Walk
  def each(&b) = super

  def reverse_each
    $calls += 1
    super
  end

  def step(n, &b) = super

  def map
    r = super
    r
  end

  def count = super
  def select(&block) = super
  def any? = super

  def inject(&b)
    $calls += 1
    super
  end

  def min(&b) = super
  def each_slice(n) = super
end

class Range; prepend Walk; end

x = (1..5)
x.each { |v| print v }
puts
p x.each { }, x.each.to_a
p x.count { true }, x.count, x.entries.size, x.none? { |v| v == 1 }, x.to_a
p x.min, x.each_slice(2).to_a
x.reverse_each { |v| print v }
puts
x.step(2) { |v| print v }
puts
p x.map { |v| v * 2 }, x.select { |v| v > 3 }, x.any? { |v| v > 9 }, x.inject { |a, b| a * b }
for v in 1..3 do print v end
puts
total = 0
x.each { |v| next if v == 2; total += v }
p total, x.each { |v| break v * 10 if v == 3 }
def first_over(range, n) = range.each { |v| return v if v > n }
p first_over(x, 3)
(1..).each { |v| print v; break if v > 2 }
puts
x.each { |a| (1..a).each { |b| print b } if a < 4 }
puts
show = proc { |v| print v, " " }
x.each(&show)
puts
[1..2, 4..5].each { |r| r.each { |v| print v } }
puts
p $calls

module Count
  def times(&b) = super

  def upto(n)
    super
  end

  def downto(n, &b) = super
  def step(limit, by) = super
end

class Integer; prepend Count; end
class Float; prepend Count; end

3.times { |v| print v }
1.upto(3) { |v| print v }
3.downto(1) { |v| print v }
1.step(7, 3) { |v| print v }
puts
p 3.times { }, 3.times.to_a, 1.upto(3).to_a
p 5.times { |v| break v if v == 2 }
1.0.step(2.0, 0.5) { |v| print v, " " }
puts

# grep and cycle with no block keep their answers
module Plain
  def grep(*a, &b) = super

  def cycle(*a, &b)
    r = super
    r
  end
end
class Range
  prepend Plain
end
p (1..3).grep(2..), (1..3).cycle(2).to_a
module Stored
  def cycle(*a)
    r = begin; super; end
    r
  end
end
class Range
  prepend Stored
end
p (1..3).cycle(2).to_a
