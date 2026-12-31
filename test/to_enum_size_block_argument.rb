# the size block of to_enum given with &, or with parameters
class Rows
  def initialize(*a) = @a = a
  def each = @a.each { |x| yield x }
  def times(n) = n.times { |i| yield i }
  def sized(&b) = to_enum(:each, &b)
  def pages(n, &b)
    return to_enum(:pages, n) { |k| @a.size / k } unless b
    @a.each_slice(n, &b)
  end
  def hooked(h) = enum_for(:times, step + 1, &h[:size])
  def step = 1
  def triple(n) = n * 3
end

def seen(x) = (puts "seen #{x.class}"; x)

r = Rows.new(1, 2, 3, 4)
b = proc { 42 }
p r.to_enum(:each, &b).size, r.enum_for(:each, &b).to_a
p r.sized { 7 }.size, r.sized.size, r.sized { 7 }.to_a
p r.pages(2).size, r.pages(2).to_a

# the block gets the arguments of the call
p r.to_enum(:times, 3) { |n| n * 2 }.size, r.to_enum(:times, 3, &->(n) { n + 1 }).size
p r.to_enum(:times, 2, &r.method(:triple)).size, r.to_enum(:times, 2, &:succ).size
p r.hooked({size: proc { |n| n * 5 }}).size, r.hooked({}).size
begin
  r.to_enum(:times, 2, &->(x, y) { 1 }).size
rescue ArgumentError => e
  puts e.message
end

# each operand runs once, in its order, and the block at each size
n = 0
e = r.to_enum(:times, seen(2), &seen(proc { |k| n += k }))
p n, e.size, e.size, e.to_a, n
p r.to_enum(:each, &seen(nil)).size

es = [1, 2, 3].map { |i| c = proc { |k| k * i }; r.to_enum(:times, i, &c) }
p es.map(&:size), es.map(&:to_a)

# a to_enum of the program's gets the block as written
class Own
  def to_enum(m, *a, &b) = [m, a, b&.call(1)]
end
c = proc { |x| x + 1 }
p Own.new.to_enum(:each, 5, &c), Own.new.to_enum(:each) { |x| x + 2 }, Own.new.to_enum(:each)

# a builtin receiver, one whose class only the run gives, and a Range
p [1, 2, 3].to_enum(:each) { 9 }.size, [1, 2, 3].to_enum(:each_slice, 2) { |k| k * 3 }.size
p [1, 2, 3].to_enum(:each) { 9 }.to_a, 3.to_enum(:times, &b).size, "ab".to_enum(:each_char) { 5 }.size
p (1..3).to_enum(:each, &b).size, (1..3).to_enum(:each, &b).to_a, {a: 1}.to_enum(:each) { 6 }.size
es = [r, [7]].map { |v| v.to_enum(:each) { 8 } }
p es.map(&:size), es.map(&:to_a)
walk = [1, 2].each
sized = [walk, 1][0].to_enum(:each) { 5 }
p sized.size, walk.size, sized.to_a
p [nil, r].map { |v| v&.to_enum(:each) { 2 }&.size }

# an operand that converts to a Proc, and one that does not
class Fifty
  def to_proc = proc { |x| x + 50 }
end
name = :succ
p r.to_enum(:times, 2, &name).size, r.to_enum(:times, 2, &Fifty.new).size, r.to_enum(:times, 2, &{2 => 8}).size
[5, "s"].each do |x|
  r.to_enum(:times, 2, &x)
rescue TypeError => e
  puts e.message
end

# more arguments than nine
class Wide
  def m(a, b, c, d, e, f, g, h, i, j) = yield(a + j)
end
p Wide.new.to_enum(:m, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10) { |*a| a.sum }.size

# a size that is no Integer, read from an Enumerator held in an Array
held = [r.to_enum(:times, 2) { Float::INFINITY }, r.to_enum(:times, 2) { |k| 2.0**k }, r.to_enum(:times, 2) { [7] }, [1].to_enum(:each) { 1.5 }]
p held[0].size, held[1].size, held[2].size, held[3].size

# a block given to a call written on a sized Enumerator
p [3, 1, 2].to_enum(:select) { 5 }.each { |z| z > 1 }, (1..3).to_enum(:map) { 5 }.each { |z| z + 1 }
p [3, 1, 2].to_enum(:each) { 5 }.each { |z| z }, {a: 1}.to_enum(:map) { 5 }.each { |k, v| v }
p [3, 1, 2].to_enum(:each) { 5 }.each { |z| break z if z == 1 }
p [3, 1, 2].to_enum(:map) { 5 }.with_index(1) { |z, i| z * i }

# a Range is walked as it is read
long = (1..2_000_000_000).to_enum(:each) { 5 }
p long.first(2), long.size, long.next, long.next, long.inspect
open_start = (..3).to_enum(:each) { 5 }
p open_start.size
begin
  open_start.first(1)
rescue TypeError => e
  puts e.message
end
