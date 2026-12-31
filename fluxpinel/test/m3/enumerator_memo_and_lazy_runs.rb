# with_object of an Enumerator with no block, Enumerator#compact, and the
# methods of Enumerator::Lazy that answer a lazy one: with_object,
# each_with_object, +, chunk, slice_before, slice_after and to_enum.
def show(name)
  puts "#{name}: #{yield.inspect}"
rescue ArgumentError, RuntimeError => e
  puts "#{name}: #{e.class}: #{e.message}"
end

steps = Enumerator.new { |y| y << 1; y.yield 2, 3; y << nil << [4, 5] }
ints = (1..).lazy

show("none") { e = %w[a b].each.with_object("m"); [e.size, e.inspect, e.to_a, e.next] }
show("map") { %w[a b].map.with_object([]) }
show("each") { memo = []; r = %w[a b].map.with_object(memo).each { |s, m| m << s }; [r.equal?(memo), memo] }
show("index") { %w[a b].each_with_index.with_object([]).with_index { |((s, i), m), j| m << [s, i, j] } }
show("steps") { steps.with_object(:m).to_a }
show("twice") { [1].each.with_object(:a).with_object(:b).to_a }
show("no method") { [1].enum_for(:transform_keys).with_object([]) }
show("count") { [1].each.with_object { } }
show("count 2") { [1].each.each_with_object(1, 2) { } }
show("compact") { [steps.compact, [nil, 2].map.compact] }
show("compact 1") { [nil].each.compact(1) }

show("lazy memo") { ints.with_object(2).map { |x, m| x * m }.first(3) }
show("lazy inspect") { (1..3).lazy.map { }.each_with_object([1]) }
show("lazy size") { [(1..3).lazy.with_object(1).size, ints.with_object(1).size, (1..3).lazy.select { }.with_object(1).size] }
show("lazy block") { (1..5).lazy.select(&:odd?).with_object([]) { |x, m| m << x } }
show("lazy each") { memo = []; r = (1..2).lazy.with_object(memo).each { |x, m| m << x }; [r.equal?(memo), memo] }
show("lazy steps") { steps.lazy.with_object(:m).to_a }
show("lazy +") { r = [0].lazy + ints; [r.class, r.map { |x| x * 2 }.first(3)] }
show("lazy + size") { r = [1].lazy + [2, 3]; [r.size, r.inspect] }

show("chunk") { ints.chunk { |x| x / 3 }.map { |k, v| [k, v.sum] }.first(3) }
show("chunk drop") { [1, 2, 3, 4, 5].lazy.chunk { |x| [nil, true, true, :_separator, :_alone][x - 1] }.to_a }
show("chunk alone") { [1, 2].lazy.chunk { :_alone }.to_a }
show("chunk key") { [1].lazy.chunk { :_x }.to_a }
show("before") { ints.slice_before { |x| x % 3 == 0 }.first(3) }
show("before pattern") { %w[a = b].lazy.slice_before("=").to_a }
show("before both") { ints.slice_before(1) { } }
seen = []
show("after") { ints.map { |x| seen << x; x }.slice_after { |x| x % 3 == 0 }.first(2) }
show("after seen") { seen }
show("after none") { ints.slice_after }

show("values") { e = steps.lazy; [e.next_values, e.peek_values, e.next_values, e.next_values, e.next] }
show("slice") { seen = []; r = (1..5).lazy.each_slice(2) { |x| seen << x }; [r.class, seen] }
show("cons") { seen = []; r = (1..3).lazy.each_cons(2) { |x, y| seen << x + y }; [r.class, seen] }
show("sizes") { [(1..5).lazy.each_slice(2).size, (1..4).lazy.each_cons(3).size, [1].lazy.each_cons(3).size, ints.each_slice(2).size] }
show("to_enum") { e = (1..5).lazy.to_enum(:each_slice, 2) { |n| n * 10 }; [e.class, e.size, e.first(1), e.inspect] }
show("eager") { (1..3).lazy.map { |x| x * 2 }.eager.size }

# what each with a block answers
p (1..3).lazy.slice_before(2).each { }, (1..3).lazy.slice_after(2).each { }, (1..3).lazy.chunk(&:odd?).each { }
p (1..3).lazy.slice_when { |a, b| b > a }.each { }, [].lazy.chunk(&:odd?).each { }
p (1..3).lazy.each_slice(2).each { }.class, (1..3).lazy.each_cons(2).each { }.class

# a count that is no Integer
p (1..3).lazy.each_slice(2.5).size, (1..3).lazy.each_slice(2.5).to_a, (1..3).lazy.each_cons(2.9).to_a
[nil, "2"].each do |n|
  (1..3).lazy.each_slice(n)
rescue TypeError => e
  puts e.message
end
