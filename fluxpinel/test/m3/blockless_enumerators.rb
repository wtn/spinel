# The Enumerator of a call with no block (each_entry, group_by, min_by, partition, find_index, map of an Enumerator,
# loop), with its size, and Range#size of a Range with no end or an end of Infinity
def t; l = caller_locations(1,1)[0].lineno; r = yield; puts "#{l}: #{r.inspect}"; rescue Exception => e; puts "#{l}: #{e.class}: #{e.message}"; end
a = [3, 1, 2]
t { a.each_entry.class }
t { a.each_entry.size }
t { a.each_entry.to_a }
t { a.each_entry.inspect }
t { a.group_by.class }
t { a.group_by.size }
t { a.group_by.inspect }
t { a.group_by.each { _1.odd? } }
t { a.group_by.with_index { |x, i| i } }
t { a.min_by.class }
t { a.min_by.size }
t { a.min_by.inspect }
t { a.min_by.each { -_1 } }
t { a.min_by(2).size }
t { a.min_by(2).inspect }
t { a.max_by.size }
t { a.max_by(2).each { _1 } }
t { a.minmax_by.size }
t { a.partition.size }
t { a.partition.each { _1 > 1 } }
t { a.sort_by.size }
t { a.sort_by.each { -_1 } }
t { a.find_index.size }
t { a.each_with_index.map.size }
t { a.each_with_index.map.class }
t { a.each_with_index.map.inspect }
t { a.each_with_index.map { |x, i| x * i } }
t { a.each_with_index.map.each { |x, i| x * i } }
t { a.each_with_index.map.with_index { |(x, i), j| x + i + j } }
t { a.each_with_index.select.size }
t { a.each_with_index.select { |x, i| i > 0 } }
t { a.each_with_index.flat_map.size }
t { a.each_with_index.reject.size }
t { a.each_with_index.group_by.size }
t { a.each_with_index.sort_by.size }
t { a.each.map.size }
t { a.each.with_index.map.size }
t { a.each_slice(2).map.size }
t { a.each_slice(2).map { _1 } }
t { a.each_slice(2).flat_map.size }
t { loop.class }
t { loop.size }
t { loop.inspect }
t { e = loop; n = 0; e.each { n += 1; break if n > 3 }; n }
t { loop.lazy.class }
t { loop.take(2) }
t { loop.first(3) }
t { loop.next }
t { loop.with_index.first(2) }
t { loop.each_slice(2).first(1) }
t { (1..).size }
t { (1..).each.size }
t { (1...).size }
t { (1..nil).size }
t { (..1).size }
t { (1.0..).size }
t { (1..2.5).size }
t { (1..10).size }
t { (1...10).size }
t { (10..1).size }
t { ("a".."z").size }
t { (1..Float::INFINITY).size }
t { (1..-Float::INFINITY).size }
t { (-Float::INFINITY..1).size }
t { (nil..nil).size }
t { (1.5..4).size }
t { (1.5..).size }
t { (0..).step(2).size }
t { (1..).each_slice(2).size }
t { (1..).lazy.size }
t { (1..).lazy.map { _1 }.size }
t { (1..).each_entry.size }
t { (1..3).each_entry.size }
t { (1..3).group_by.size }
t { (1..3).min_by.size }
t { {a: 1}.group_by.size }
t { {a: 1}.min_by.size }
t { {a: 1}.each_entry.size }
t { {a: 1}.each_entry.to_a }
t { [1,2,3].each_entry.next }
t { [[1, 2], [3]].each_entry.to_a }
t { a.sum.class }
t { a.each_cons(2).group_by.size }
t { a.cycle.group_by.size }
t { a.cycle.size }
h = {a: 1, b: 2}
t { a.group_by.with_index { |x, i| i % 2 } }
t { a.group_by.each_with_index { |x, i| i % 2 } }
t { a.group_by.with_object(:m) { |x, m| x } }
t { a.partition.with_index { |x, i| i > 0 } }
t { a.min_by.with_index { |x, i| -i } }
t { a.max_by(2).with_index { |x, i| i } }
t { a.minmax_by.with_index { |x, i| -i } }
t { a.map.with_index(1) { |x, i| x * i } }
t { a.each_entry.with_index.to_a }
t { a.each_entry.each { |x| x } }
t { a.group_by.with_index(5).to_a }
t { a.group_by.each { |x| break 7 } }
t { a.group_by.with_index { |x, i| break 8 } }
t { h.group_by.with_index { |(k, v), i| i } }
t { h.group_by { |k, v| v.odd? } }
t { h.group_by.each { |k, v| v.odd? } }
t { h.min_by.each { |k, v| -v } }
t { h.partition.each { |k, v| v > 1 } }
t { h.each_entry.to_a }
t { h.find.inspect }
t { a.find.size }
t { a.find_index.size }
t { a.find_index.each { _1 == 1 } }
t { a.find_index(1) }
t { a.find.each { _1 == 1 } }
t { a.take_while.size }
t { a.take_while.each { _1 > 2 } }
t { a.drop_while.each { _1 > 2 } }
t { a.each_with_index.map.with_index { |(x, i), j| [x, i, j] } }
t { a.each_with_index.select.with_index { |(x, i), j| j > 0 } }
t { a.each_slice(2).map.with_index { |s, i| [s, i] } }
t { a.each.group_by.size }
t { a.each.group_by { _1 % 2 } }
t { a.each.group_by.each { _1 % 2 } }
t { (1..6).group_by.size }
t { (1..6).group_by.each { _1 % 3 } }
t { (1..6).min_by.each { -_1 } }
t { (1..).group_by.size }
t { ("a".."c").group_by.size }
t { ("a".."c").group_by.each { _1 } }
t { ("a".."c").each_entry.size }
t { n = 0; loop.each { n += 1; break n if n > 4 } }
t { n = 0; loop.with_index { |_, i| break i if i > 2 } }
t { e = loop; e.size }
t { e = loop; e.next }
t { loop.each_slice(2).first(1) }
t { loop.lazy.map { 1 }.first(2) }
t { loop { break 3 } }
t { n = 0; r = loop { n += 1; raise StopIteration, "x" if n > 1 }; r }
t { n = 0; loop.each { n += 1; raise StopIteration if n > 2 }; n }
t { loop.take(1) }
t { loop.inspect }
t { Object.new.instance_eval { loop.size } }
class Foo; def go = loop; def n = (n = 0; go.each { n += 1; break n if n > 2 }); end
t { Foo.new.go.inspect.sub(/0x\h+/, "0xX") }
t { Foo.new.go.size }
t { Foo.new.n }
t { (1..3).each_entry.to_a }
t { [[1, 2], [3]].each_entry.with_index.to_a }
t { [1,2].to_enum(:map).size }
t { [1,2].to_enum(:group_by).size }
t { (1..).size }; t { (1...).size }; t { (..1).size }; t { (...1).size }; t { (nil..nil).size }; t { (1.0..).size }
t { ("a"..).size }; t { (1..Float::INFINITY).size }; t { (1...Float::INFINITY).size }; t { (1.5..Float::INFINITY).size }
t { (1..2.5).size }; t { (1..-Float::INFINITY).size }; t { (-Float::INFINITY..1).size }; t { (Float::INFINITY..1).size }
t { (0.5..2).size }; t { (nil..1.5).size }; t { (1r..).size }; t { (Time.at(0)..).size }
