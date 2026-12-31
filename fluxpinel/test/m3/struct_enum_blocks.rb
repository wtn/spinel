S = Struct.new(:a, :b, :c)
s = S.new(3, 1, 2)

# the methods of Enumerable that return the Struct
p s.each_entry { |x| p x }.equal?(s)
p s.reverse_each { |x| p x }.equal?(s)
p s.each_with_index { |x, i| p [x, i] }.equal?(s)
p s.each_slice(2) { |x| p x }.equal?(s)
p s.each_cons(2) { |x| p x }.equal?(s)
s.each_entry { |x| s.c = 5 if x == 3; p x }
s.c = 2

p s.cycle(2) { |x| p x }
p s.cycle { |x| break x }
p s.reverse_each { |x| break x * 10 }
p s.collect_concat { |x| [x, [x]] }
p s.minmax_by { |x| -x }

# a member that the block sets is read after it
x = S.new(3, 1, 2)
r = []
x.cycle(2) { |v| r << v; x.c = 10 }
p r
x.c = 2
r = []
x.cycle(1).each { |v| r << v; x.c = 10 }
p r
x.c = 2
p x.collect_concat { |v| x.c = 10; [v] }
x.c = 2
p x.minmax_by { |v| x.c = 10; v }

def leave(s) = s.each_entry { |x| return x }
p leave(s)

# with no block, an Enumerator over the Struct
%i[each_entry reverse_each cycle collect_concat minmax_by].each do |m|
  e = s.public_send(m)
  p s.respond_to?(m), e, e.size, e.first(4)
end
p s.cycle(2), s.cycle(2).size, s.cycle(2).to_a
p s.reverse_each.with_index.to_a
p s.collect_concat.with_index { |x, i| [x] * i }

# an each of the program
class Own < S
  def each
    yield 7
    yield 8
    self
  end

  def backwards = reverse_each { |x| p x }
end
o = Own.new(1, 2, 3)
p o.each_entry { |x| p x }.equal?(o)
p o.backwards.equal?(o)
p o.cycle(2) { |x| p x }
p o.collect_concat { |x| [x, x] }
p o.minmax_by { |x| -x }

# super from a class below the Struct
class Below < S
  def reverse_each = super
  def cycle(n = nil) = super
  def backwards = reverse_each { |x| p x }
end
b = Below.new(1, 2, 3)
p b.backwards.equal?(b)
p b.cycle(1) { |x| p x }

# a Data has no Enumerable
begin
  Data.define(:a).new(1).reverse_each { }
rescue NoMethodError => e
  p e.name
end
