# Lazy#slice_before, slice_after and chunk return a Lazy, and read only what
# the chain takes from a source with no end.
e = [1, 2, 3, 4, 5].lazy
p e.slice_before(&:even?).class, e.slice_after(4).class, e.chunk(&:even?).class
p e.slice_before(&:even?).to_a, e.slice_before(3).to_a
p e.slice_after(&:even?).to_a, e.slice_after(3).to_a
p e.chunk(&:even?).to_a

p (1..).lazy.slice_before { |x| x % 3 == 0 }.map(&:sum).first(3)
p (1..).lazy.slice_after { |x| x % 3 == 0 }.reject { |a| a.size < 3 }.first(2)
p (1..).lazy.chunk { |x| x / 3 }.first(3)

log = []
c = [1, 2, 3, 4].lazy.map { |x| log << x; x }.chunk(&:odd?)
p log, c.first, log, c.next, c.next, c.size

# the keys of chunk with a meaning
a = [1, 1, 2, nil, 3, 3].lazy
p a.chunk { |x| x }.to_a
p a.chunk { |x| x == 2 ? :_alone : x.nil? ? :_separator : true }.to_a
begin
  a.chunk { |x| :_other }.to_a
rescue RuntimeError => x
  p x.message
end

p({ a: 1, b: 2 }.lazy.slice_before { |k, v| v == 2 }.to_a)
p({ a: 1, b: 2 }.lazy.chunk { |k, v| v }.to_a)
p [].lazy.chunk { |x| x }.to_a, [].lazy.slice_before(1).to_a

def try
  p yield
rescue ArgumentError => x
  puts x.message
end
try { e.slice_before }
try { e.slice_before(1) { |x| x } }
try { e.slice_after }
try { e.slice_when }
try { e.chunk_while }
