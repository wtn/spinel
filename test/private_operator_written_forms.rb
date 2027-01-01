# An operator write, a fold by name and a `&.` call ask the visibility of the
# operator as the call written out does.
class Coin
  def initialize(v) = @v = v
  def own = [self].map { |c| c.add(1) }
  def add(o) = self + o
  def twice(o) = o * 2
  def grow(o) = (o *= 3)
  def fold(list) = list.inject(:*)
  def inspect = "Coin(#{@v})"
  protected def *(o) = [:times, @v, o]
  private
  def +(o) = [:plus, @v, o]
  def -(o) = [:minus, @v, o]
  def <<(o) = [:app, o]
end
class Open
  def +(o) = [:open, o]
end
Pair = Struct.new(:a)

def try(label)
  puts "#{label}: #{yield.inspect}"
rescue NoMethodError => e
  puts "#{label}: #{e.message} #{e.name.inspect} #{e.args}"
end

c = Coin.new(1)
box = [c, 2][ARGV.size]
try("own") { c.own }
try("protected, in the class") { [c.twice(c), c.grow(c)] }
[c, box].each_with_index do |x, i|
  try("#{i} local") { y = x; y += 1; y }
  try("#{i} protected") { y = x; y *= 2; y }
  try("#{i} ivar") { @y = x; @y -= 1; @y }
  try("#{i} global") { $y = x; $y <<= 1; $y }
  try("#{i} element") { a = [x]; a[0] += 1; a }
  try("#{i} key") { h = {k: x}; h[:k] -= 1; h }
end
try("typed local") { y = Coin.new(3); y += 1; y }
try("member") { s = Pair.new(box); s.a += 1; s.a }
try("safe") { c&.+(1) }
try("safe, boxed") { box&.+(1) }
try("safe, nil") { [nil, 1][ARGV.size]&.+(raise("not run")) }
try("inject") { [c, 2].inject(:+) }
try("inject, boxed") { [box, 2].inject(:-) }
try("inject, an initial value") { [2].inject(c, :+) }
try("reduce, a block") { [c, 2].reduce(&:<<) }
try("inject, protected") { [c, 2].inject(:*) }
try("inject, protected, in the class") { c.fold([c, 2]) }

# the values and the objects that take the call
n = 1
n += 2
i = -1
list = [5, 6]
list[i += 1] += 10
p n, list, i, [1, 2, 3].inject(:+), [1, 2].inject(10, :+), (1..4).reduce(&:-), [].inject(:+), ["a", "b"].inject("+")
open = Open.new
open += 4
p open, [Open.new, 1].inject(:+), [Open.new, 1][ARGV.size]&.+(2)

# defined? asks how the call is written
def asked(x) = [defined?(x&.+(1)), defined?((x&.+(1))), defined?(x&.+(1).size), defined?([x, 4].inject(:+)), defined?(x += 1)]
p asked(3), asked(nil), asked("s")
