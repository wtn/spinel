# chunk answers an Enumerator, which calls the block when it is walked, and again for each walk.
def show(label)
  puts "#{label}: #{yield.inspect}"
rescue StandardError => error
  puts "#{label}: #{error.class} #{error.message}"
end

class Pairs
  include Enumerable
  def each
    yield 1, 2
    yield 3
    yield nil
    yield
  end
end

class Sized < Pairs
  def size = 9
end

class Key
  attr_reader :v
  def initialize(v) = @v = v
  def ==(other) = other.is_a?(Key) && v == other.v
end

[[1, 2, 4], 1..4, { a: 1, b: 2 }, [1, 2].each, Pairs.new, [1, 2].lazy].each do |source|
  calls = 0
  enum = source.chunk { |*| calls += 1; true }
  p [enum.class, calls, enum.size]
  enum.to_a
  first = calls
  enum.first
  p [first, calls > first]
end

# the block runs in a walk only
show("break") { [1, 2].chunk { break :b }.class }
show("break, walked") { [1, 2].chunk { break :b }.to_a }
show("raise") { [1].chunk { raise "x" }.class }
show("raise, walked") { [1, 2].chunk { |x| raise "x" if x == 2; x }.each { |k, _| p k } }
def leave(source) = source.chunk { |x| return [:left, x] }.class
def leave_walked(source) = [source.chunk { |x| return [:left, x] }.to_a, :end]
p leave([1]), leave_walked([1])
list = [1, 2]
later = list.chunk(&:odd?)
list << 4
p later.to_a

# keys
show("runs") { [1, 3, 2, 4, 5].chunk(&:odd?).to_a }
show("==") { [1, 1.0, 2].chunk { |x| x }.to_a }
show("own ==") { [1, 1, 2].chunk { |x| Key.new(x) }.map { |k, v| [k.v, v] } }
show("false") { [1, 2].chunk { false }.to_a }
show("dropped") { (1..6).chunk { |x| x == 2 ? nil : x == 4 ? :_separator : :z }.to_a }
show("alone") { (1..4).chunk { |x| x == 2 || x == 3 ? :_alone : :z }.to_a }
show("alone, stopped") { r = []; (1..3).chunk { |x| x == 1 ? 1 : :_alone }.each { |k, _| r << k; break r if r.size == 2 } }
show("reserved") { [1].chunk { :_x }.class }
show("reserved, walked") { [1].chunk { :_x }.to_a }
show("reserved, with a null") { [1].chunk { :"_alone\0x" }.to_a }
show("String") { [1].chunk { "_x" }.to_a }

# elements
show("pairs") { Pairs.new.chunk { |a, b| b.inspect }.to_a }
show("Hash") { { a: 1, b: 1, c: 2 }.chunk { |_, v| v }.to_a }
show("endless") { (1..).chunk { |x| x / 3 }.first(2) }
show("String Range") { ("a".."d").chunk { |x| x < "c" }.to_a }
show("empty") { [[].chunk { 1 }.to_a, {}.chunk { 1 }.first] }

# the Enumerator
enum = [1, 2, 4].chunk(&:odd?)
p enum.next, enum.peek, enum.next
show("end") { enum.next }
p enum.with_index.to_a, enum.each { |_, _| }, enum.to_h
show("nested") { [1, 1, 2, 3].chunk { |x| x }.chunk { |_, v| v.size }.to_a }
show("Lazy") { (1..).lazy.chunk { |x| x / 3 }.map { |_, v| v.sum }.first(3) }
show("bind_call") { Enumerable.instance_method(:chunk).bind_call([1, 2]) { |x| x }.to_a }

# with no block
p [1, 2].chunk.inspect, [1, 2, 4].chunk.with_index { |_, i| i > 0 }.to_a, [1].lazy.chunk.class
p [[1, 2], { a: 1 }, 1..4, 1.., Pairs.new, Sized.new].map { |source| source.chunk.size }
show("argument") { [1].chunk(1) }
show("argument and block") { [1].chunk(1) { } }
show("Integer") { 3.chunk { } }
p [[], {}, 1..2, Pairs.new, [].each, [].lazy, 3, nil].map { |source| source.respond_to?(:chunk) }
