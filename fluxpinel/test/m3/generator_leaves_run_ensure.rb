# Leaving the block of an Enumerator early runs the ensure of the generator
# or of the method that the Enumerator calls.
class Numbers
  include Enumerable

  def each
    return to_enum(:each) unless block_given?
    begin
      yield 1
      yield 2
      yield 3
    ensure
      puts "each closed"
    end
  end
end

def gen
  Enumerator.new do |y|
    y << 1
    y << 2
    y.yield 3
    :end
  ensure
    puts "closed"
  end
end

def leave(e)
  e.each { |x| return x }
end

[gen, Numbers.new.each].each do |e|
  p e.each { |x| break x if x == 2 }
  p leave(e)
  p catch(:out) { e.each { |x| throw :out, x } }
  begin
    e.each { |x| raise "no #{x}" }
  rescue RuntimeError => err
    puts err.message
  end
  p e.first, e.first(2), e.take(1), e.include?(1)
  p e.find { |x| x == 2 }, e.find_index { |x| x == 2 }, e.any? { |x| x == 1 }, e.any?(1), e.all?(2)
  p e.take_while { |x| x < 2 }
  p e.map { |x| break x }, e.select { |x| break x }, e.each_slice(2) { |x| break x }
  p e.each_with_index { |x, i| break [x, i] }, e.with_index(1) { |x, i| break [x, i] }
  p e.each_with_object([]) { |x, a| break a << x }
  p e.map.with_index { |x, i| break [x, i] }
  p e.lazy.map { |x| x * 2 }.first(1)
  p [7].zip(e)
  for x in e
    break
  end
  p x
end

# nested generators close from the inside
outer = Enumerator.new do |y|
  gen.each { |x| y << x }
ensure
  puts "outer closed"
end
p outer.each { |x| break x }

# a lock and a file
lock = Mutex.new
Enumerator.new { |y| lock.synchronize { y << 1 } }.each { break }
p lock.locked?
file = nil
p Enumerator.new { |y| File.open(__FILE__) { |f| file = f; f.each_line { |l| y << l } } }.first[0, 9]
p file.closed?

# the generator sees the raise of the block, and what the block answers
rescued = Enumerator.new do |y|
  y << 1
  :unreached
rescue => e
  y << e.message
  :rescued
end
p rescued.each { |x| x == 1 ? raise("from the block") : p(x) }
p Enumerator.new { |y| [y.yield(1), y.yield(2)] }.each { |x| x * 10 }
Enumerator.new { |y| p y.yield(1) }.map { |x| x * 10 }

# next leaves the generator where it is
e = gen
p e.next, e.next, e.next
begin
  e.next
rescue StopIteration => s
  p s.result
end

# the size stays
sized = Enumerator.new(3) { |y| 3.times { |i| y << i } }
p sized.with_index.size, sized.each_slice(2).size, gen.with_index.size

# a lambda takes the values of one step as the parameters it has
none = -> { $n += 1; true }
three = ->(a, b, c = 9) { $n += a + b + c; true }
pairs = Enumerator.new { |y| y.yield 1, 2; y.yield 3, 4 }
$n = 0
%i[select reject find_all partition find sort_by each_entry].each do |m|
  [none, three].each do |l|
    r = begin
      pairs.__send__(m, &l)
    rescue ArgumentError, NoMethodError => e
      e.class
    end
    p [m, r.is_a?(Enumerator) ? r.class : r, $n]
  end
end
begin
  Enumerator.new { |y| y << [1, 2] }.select(&none)
rescue ArgumentError => e
  puts e.message
end

# zip of an Array closes the generators it reads, zip of another receiver does not
def closing(n = 3)
  Enumerator.new do |y|
    n.times { |i| y << i }
  ensure
    $closed += 1
  end
end
[[5, 6], [5, 6].each, 1..2, { a: 1 }, Struct.new(:a).new(7), closing, closing(4)].each do |r|
  $closed = 0
  rows = r.zip(closing)
  plain = $closed
  seen = []
  r.zip(closing) { |a| seen << a }
  p [rows, plain, seen == rows, $closed - plain]
end

# y.yield and the yield of an each: a collecting method answers nil to them
class Told
  include Enumerable
  def each
    $said << yield(1) << yield(2)
    self
  end
end
told = Enumerator.new { |y| $said << y.yield(1) << y.yield(2) }
[told, Told.new, Told.new.to_enum].each do |e|
  %i[map select reject partition filter_map uniq count find_index sort_by each_entry each_with_index].each do |m|
    $said = []
    e.__send__(m) { 7 }
    said = $said
    next p([m, said]) if e.is_a?(Told)
    p [m, said] + [e.each_with_index, e.with_index(1), e.each_slice(1), e.map].map { |c|
      $said = []
      c.__send__(m) { 7 }
      $said
    }
  end
end

# the size of a method without a block stays through the next one
%i[select reject map flat_map filter_map partition group_by sort_by min_by find take_while].each do |m|
  e = Enumerator.new(5) { |y| y << 1 }.__send__(m)
  p [m, e.size, e.with_index.size, e.each_with_index.size, e.with_object(0).size, e.each_slice(2).size]
end

# zip of a lazy one closes no generator, with a block and without one
$closed = 0
p [1, 2].lazy.zip(closing) { |a| p a }
p [1, 2].lazy.zip(closing).to_a, $closed
