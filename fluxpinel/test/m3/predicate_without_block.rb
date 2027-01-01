# any?, all?, none? and one? with no block, and with a pattern.
def t
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message}"
end

ranges = [(1..3), (3..1), (1...2), ("a".."c"), (:a..:b), (1..2.5)]
p ranges.map(&:any?), ranges.map(&:all?), ranges.map(&:none?), ranges.map(&:one?)
t { (1..).any? }
t { (1..).one? }
t { (1..Float::INFINITY).none? }
t { [nil, 2].cycle.any? }
t { [nil, 2].cycle.all? }
t { Enumerator.produce(1, &:succ).one? }
t { (..3).any? }
t { (1.0..2.0).all? }

seen = []
e = Enumerator.new { |y| 5.times { |i| seen << i; y << (i.zero? ? nil : i) } }
p e.any?, e.all?, e.none?, e.one?, seen
p "a\nb".each_line.all?, [1, nil].each_with_index.all?, { a: nil }.any?

# the ensure of a generator runs when the walk stops early
m = Mutex.new
[nil, 2].each do |size|
  g = Enumerator.new(size) do |y|
    m.synchronize { y << 1; y << nil; y << 3 }
  ensure
    puts "closed"
  end
  p g.any?, g.all?, g.none?, g.one?, g.any?(1), g.one?(Integer), m.locked?
end
def nums
  return to_enum(:nums) { 2 } unless block_given?
  yield 1
  yield nil
ensure
  puts "closed" if block_given?
end
p nums.any?, nums.all?

t { (1..3).any?(2, 3) }
t { { a: 1 }.all?(1, 2) }
t { [1].none?(1, 2) }
t { [nil].cycle.any?(1, 2) }

# a pattern wins over the block, with a warning
$stderr = $stdout
def unused(x) = x.any?(Integer) { raise "called" }
p unused([1]), unused(1..2), unused({ a: 1 }), unused([1].each), unused(Struct.new(:a).new(1))
$VERBOSE = nil
p unused([nil])
