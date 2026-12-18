# The pairs that sort, sort! and minmax pass to a block, in CRuby's order, so
# a comparison that depends on the order sorts the same way.
def trace(name, a)
  log = []
  yield a, log
  puts "#{name} #{a.size}: #{log.inspect}"
end

[2, 3, 4, 5, 6, 7, 8, 9].each do |n|
  src = (1..n).map { |i| (i * 7) % 11 }
  trace("sort", src.dup) { |a, log| a.sort { |x, y| log << [x, y]; x <=> y } }
  trace("sort!", src.dup) { |a, log| a.sort! { |x, y| log << [x, y]; x <=> y } }
  trace("min", src.dup) { |a, log| a.min { |x, y| log << [x, y]; x <=> y } }
  trace("max", src.dup) { |a, log| a.max { |x, y| log << [x, y]; x <=> y } }
  trace("minmax", src.dup) { |a, log| a.minmax { |x, y| log << [x, y]; x <=> y } }
end

p [3, 1, 2].sort { |x, y| p [x, y]; x <=> y }
p [1, 2].sort { |x, y| p [x, y]; y <=> x }
p [4, 4, 1].minmax { |x, y| x <=> y }

# longer arrays: the whole sequence of pairs, as a checksum
def sum(x) = x.flatten.each_with_index.sum { |v, i| (v + 1) * (i + 3) } % 1000003

seed = 12345
next_value = lambda do |m|
  seed = (seed * 1103515245 + 12345) % 2147483648
  seed / 65536 % m
end
[10, 11, 15, 17, 20, 25, 33, 40].each do |n|
  [3, 1000].each do |range|
    src = Array.new(n) { next_value.call(range) }
    log = []
    sorted = src.sort { |x, y| log << [x, y]; x <=> y }
    puts "sort #{n}/#{range}: #{log.size} #{sum(log)} #{sum(sorted)}"
    ties = src.each_with_index.sort { |p, q| p[0] <=> q[0] }.map(&:last)
    puts "ties #{n}/#{range}: #{sum(ties)}"
  end
end
