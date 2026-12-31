# The methods of an endless Enumerator that is not lazy end as soon as the answer is known.
def sources
  { range: (1..).each, step: 1.step, by: (1..).step(2), cycle: [1, 2, 3].cycle, slices: (1..).each_slice(2),
    pairs: (1..).each_with_index, times: 1.upto(Float::INFINITY), string: ("a"..).each,
    generator: Enumerator.new { |y| i = 0; loop { y << (i += 1) } }, produce: Enumerator.produce(1, &:succ) }
end

sources.each do |name, e|
  third = e.first(3).last
  p [name, e.any?, e.none?, e.one?, e.one? { true }, e.find_index(third), e.include?(third)]
  p e.zip([7]) { |x| break x }, e.zip(e) { |x| break x }, e.cycle { |x| break x }
end
p [3, nil].cycle.all?, [nil, 3].cycle.any?, [nil, 3].cycle.one?

# zip runs the block as each yields
log = []
source = Enumerator.new do |y|
  log << :one
  y << 1
  log << :two
  y.yield 2, 3
ensure
  log << :closed
end
p source.zip(4.., [5]) { |row| log << row }
p log
log.clear
p source.zip([4]) { |a, b| break a + b }
p log
(1..3).each.zip([4], &->(a, b) { p [a, b] })
(1..2).each.zip { |x| p x }
p (1..).zip({ a: 1 }, "a".."b") { |row| break row }
begin
  (1..).each.zip(5) { }
rescue TypeError => e
  puts e.message
end

# a finite source, and a Range
p [1, 2].each.find_index(2), [1, 2].each.find_index(3), { a: 1 }.each.find_index([:a, 1])
p [Integer, 3].each.find_index(Integer), "abc".each_char.find_index("c")
p [].each.any?, [].each.all?, [].each.none?, [].each.one?, [nil, 1].each.one?, [1, nil].each.all?
p (1..).any?, (1..).none?, (1..).one?, (1..).one? { |x| x < 3 }, ("a"..).any?
p (1..3).any?, (1..0).any?, (1..1).one?, ("a".."c").none?
begin
  (..3).any?
rescue TypeError => e
  puts e.message
end
begin
  [1].each.find_index(1, 2)
rescue ArgumentError => e
  puts e.message
end
