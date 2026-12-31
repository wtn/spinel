# each_entry without a block on an Array, a Hash and a Range
list = [3, 1, 2]
entries = list.each_entry
p entries, entries.size, entries.next, entries.map { |x| x + 1 }
list << 4
p entries.size, entries.to_a, entries.with_index(1).to_a.last, entries.each { }.equal?(list)
p({ a: 1 }.each_entry.to_a, (1..3).each_entry, (1..3).each_entry.size, ("a".."c").each_entry.to_a)
p (1..).each_entry.first(2), (1..).each_entry.size, (1..).each_entry { |x| break x }
p (10**20..).each_entry.first(2), (10**20..).each_entry { |x| break x }
begin
  (..3).each_entry.to_a
rescue TypeError => e
  puts e.message
end

# minmax compares two values with each other, then with the minimum and the maximum
def log_of(source)
  log = []
  [source.minmax { |a, b| log << [a, b]; a <=> b }, log]
end
[[], [1], [2, 1], [1, 1, 1], [3, 1, 2], [5, 4, 3, 2, 1], [2, 1, 4, 3, 0, 9]].each { |a| p log_of(a), log_of(a.each) }
p log_of(1..5), log_of("a".."c"), log_of({ a: 2, b: 1, c: 3 }), log_of(1.upto(4)), log_of(10**20..10**20 + 2)
p (1..).minmax { |a, b| break [a, b] }, (1..).each.minmax { |a, b| break [a, b] }
begin
  [3, 1].minmax { nil }
rescue ArgumentError => e
  puts e.message
end

# size and count of a Range with a side open
p (1..).size, (1...).size, (1..).count, (..1).count, (nil..nil).count, ("a"..).count, (Time.at(0)..).count
begin
  (..1).size
rescue TypeError => e
  puts e.message
end

# the block of count runs as the Range is walked
p (1..).count { |x| break x if x > 3 }, ("a"..).count { |x| break x if x == "c" }
p (10**20..).count { |x| break x }, (1..10**20).count { |x| break x }
p (1..5).count(&:even?), ("a".."c").count { |x| x > "a" }, (1..5).count(3)
def over(n) = (1..).count { |x| return x if x > n }
p over(5)
