# A call with no block on a Range that is endless or too long to list makes an
# Enumerator that reads the Range as it is pulled. each_entry and with_object
# with no block.
r = (1..)
%i[map collect flat_map collect_concat select filter find_all reject filter_map sort_by each each_with_index each_entry].each do |m|
  e = r.send(m)
  p [m, e.first(2), e.next, e.size, e]
end
p (1..Float::INFINITY).map.first(2), (1...).select.first(2)
p r.map.with_index { |x, i| break [x, i] if i == 3 }
p r.select.with_index(1).first(2), r.map.with_object(:memo).first(1)
p r.map.each { |x| break x if x > 3 }
p r.map.lazy.map { |x| x * 2 }.first(2)
e = r.reject
p e.next, e.next, e.peek
p e.rewind.next

long = (1..10**12)
p long.map.first(2), long.each.size, long.each_with_index.first(2), long.select.next
p long.reverse_each.first(2), long.reverse_each.size
p long.reverse_each { |x| break x }

p r.reverse_each
begin
  r.reverse_each.first
rescue TypeError => e
  puts e.message
end
begin
  r.reverse_each { |x| p x }
rescue TypeError => e
  puts e.message
end

p (..3).map, (..3).each, (..3).reverse_each.first(2)
begin
  (..3).map.first
rescue TypeError => e
  puts e.message
end
p (1...4).reverse_each { |x| p x }
(3..1).reverse_each { |x| p x }
(-9223372036854775808..-9223372036854775807).reverse_each { |x| p x }

p (1..3).each_entry.to_a, [[1, 2]].each_entry.map { |a, b| b }, {a: 1}.each_entry.next
p [1, 2].each_entry, [1, 2].each_entry.size

e = [1, 2].each.with_object([])
p e, e.size, e.next
p e.each { |x, memo| memo << x * 2 }
p (1..3).map.with_object(:z).to_a, [1].each.with_index(1).with_object(:z).to_a
begin
  [1].each.with_object
rescue ArgumentError => e
  puts e.message
end
