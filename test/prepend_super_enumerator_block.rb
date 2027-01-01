# A bare super in a module prepended to Enumerator hands the block on, and a
# method of a reopened Enumerator may hand its block an Array or Hash

module Walk
  def each(&b)
    super
  end

  def map
    super
  end

  def count(*a)
    r = super
    r
  end

  def with_index(n = 0, &b) = super
end

class Enumerator
  prepend Walk

  def pairs
    each { |v| yield [v, 1] }
  end

  def keyed(&b) = each { |v| b.call({ k: v }) }

  def whole
    yield to_a
  end
end

[1, 2].each.each { |v| print v, " " }
puts
"ab".each_char.each { |v| print v, " " }
puts
[5, 6].each_with_index.each { |v, i| print v, i, " " }
puts
{ a: 1 }.each.each { |k, v| p k, v }
(1..3).each_slice(2).each { |v| p v }
gen = Enumerator.new { |y| y << 1; y << 2 }
p gen.each { |v| break v * 10 }
p gen.each.class, gen.next, gen.to_a, gen.lazy.map { |v| v + 1 }.first(1)
p gen.map { |v| v + 1 }, gen.count { |v| v > 1 }, gen.count
p gen.with_index.to_a
gen.with_index(1) { |v, i| print v, i, " " }
puts

e = [1, 2].each
e.pairs { |x| p x }
e.pairs { |x| x << "s"; p x }
e.pairs { |a, b| p a + b }
e.keyed { |x| x[:z] = "q"; p x }
kept = []
e.whole { |x| kept << x }
e.whole { |x| x << 2.5; p x }
p kept, e.whole { |x| x.size }, e.whole(&:first)
module Listed
  def select(&b)
    super
  end
end
class Enumerator; prepend Listed; end
p [4, 5].each.select.class, [4, 5].each.select { |v| v > 4 }
