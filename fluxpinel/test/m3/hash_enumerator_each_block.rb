# each with a block on an Enumerator of a Hash returns what the method returns
# with that block.
def t
  p yield
rescue => e
  puts "#{e.class}: #{e.message}"
end
h = { a: 1, b: 2, c: 3 }

%i[select filter reject map flat_map filter_map find_all sort_by partition find].each do |m|
  t { h.send(m).each { |k, v| v.odd? ? 1 : nil } } unless m == :sort_by
  t { h.send(m).with_index { |(k, v), i| i } }
  t { h.send(m).with_index(1).each { |(k, v), i| i } }
  t { h.send(m).each_with_index.each { |(k, v), i| -i } }
  p h.send(m)
end

%i[each each_pair each_key each_value each_with_index reverse_each].each do |m|
  t { h.send(m).each { } }
  t { h.send(m).with_index.each { } }
  t { h.send(m).with_index(2).with_index.each { } }
  t { h.send(m).each_with_index.each { } }
end
t { h.each_slice(2).with_index.each { } }
t { h.cycle(1).with_index.each { } }
t { [5, 6].each.with_index.each { } }
t { (1..2).each.with_index.each { } }

e = h.select
p e.size, e.next, e.next, e.to_a
h[:d] = 4
p e.size, e.to_a
t { h.select.each { break :out } }
t { {}.select.each { true } }

t { "a b".split(nil, 2, 3) }
t { "a b".split(" ", 2, 3) }
t { "a b".split(nil, 2) }

p [1].to_enum(:find) { 7 }.size, (..5).to_enum(:each) { 6 }.size
t { h.each.each_entry.with_index.each { } }
t { h.each.each_slice(2).with_index.each { } }
