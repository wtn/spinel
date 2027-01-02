# Lazy#chunk, and chunk with no block on an Enumerator, a Range and a Hash.
def runs(l) = l.lazy.chunk { |x| x / 3 }
p runs(1..).first(3), runs([1, 2, 3]).to_a
q = [1, nil, 2, 2].lazy.chunk { |x| x }
p q.first, q.to_a, q.class, q.size
p [1, 2, 3, 4].lazy.chunk { |x| x < 3 ? :_alone : :_separator }.to_a
p({ a: 1, b: 1, c: 2 }.lazy.chunk { |_, v| v }.map { |k, v| [k, v.size] }.to_a)
p [1, 1, 2].lazy.chunk.each(&:odd?).to_a, [1, 2].lazy.chunk.size
begin
  [1].lazy.chunk { :_other }.to_a
rescue RuntimeError => e
  puts e.message
end

seen = []
p (1..).lazy.map { |x| seen << x; x }.chunk(&:even?).first(2), seen
seen = []
p (1..).lazy.map { |x| seen << x; x }.chunk { |x| x == 1 ? 1 : :_alone }.first(2), seen

p [1, 1, 2].to_enum(:each).chunk.each { |x| x.odd? }.to_a
p [5, 5, 6].each_with_index.chunk.each { |x, _| x }.to_a
p 3.times.chunk.each(&:even?).to_a
p (1..4).chunk.each { |x| x < 3 }.to_a, (1..3).chunk.each(&:odd?).to_a
p({ a: 1, b: 1 }.chunk.each { |_, v| v }.to_a)
