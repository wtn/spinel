# ObjectSpace.each_object of a class or a module of the program: its live instances
class A
  attr_reader :n
  def initialize(n) = @n = n
end
class B < A; end
module Tag; end
class T; include Tag; def initialize(n) = @n = n; def n = @n; end
class Str < String; end
class Arr < Array; end
class Hsh < Hash; end
class Err < StandardError; end
Rec = Struct.new(:n)
Dat = Data.define(:n)
$keep = [A.new(1), A.new(2), B.new(3), T.new(4), T.new(5), Str.new("s"), Arr.new([1]), Hsh.new, Err.new("e"), Rec.new(6), Rec.new(7), Dat.new(n: 8)]
one = Object.new.extend(Tag)
def one.n = 9
r = []
p ObjectSpace.each_object(A) { |x| r << x.n }, r.sort
p ObjectSpace.each_object(B).map(&:n), ObjectSpace.each_object(Tag).map(&:n).sort, ObjectSpace.each_object(Rec).map(&:n).sort, ObjectSpace.each_object(Dat).map(&:n)
p ObjectSpace.each_object(Str).to_a, ObjectSpace.each_object(Arr).to_a, ObjectSpace.each_object(Hsh).to_a, ObjectSpace.each_object(Err).map(&:message)
p ObjectSpace.each_object(Class.new) { }, ObjectSpace.each_object(B).class, ObjectSpace.each_object(A) { break :left }
# an object that is gone is not listed, and one that the block makes is not either
class Gone; end
def make = (200.times { Gone.new }; nil)
make
[0] * 1000
p ObjectSpace.each_object(Gone) { } <= 200, ObjectSpace.garbage_collect
n = ObjectSpace.each_object(B) { |b| $keep << B.new(b.n + 1) }
p n, ObjectSpace.each_object(B).map(&:n).sort
many = Array.new(20_000) { |i| B.new(i) }
p ObjectSpace.each_object(B).sum(&:n) == many.sum(&:n) + 7
t = Thread.new { ObjectSpace.each_object(B) { } }
p t.value
[1, nil, "A"].each do |k|
  ObjectSpace.each_object(k) { }
rescue TypeError => e
  puts e.message
end
