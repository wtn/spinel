# Array#insert and String#insert, which take an index and any number of
# values and call no block, through a splat and a block argument: a
# forwarder, a same-named method, and a method_missing send.
class V
  def initialize = @o = [1, 2]
  def method_missing(m, *a, &b) = @o.__send__(m, *a, &b)
  def respond_to_missing?(m, p = false) = @o.respond_to?(m, p) || super
end
v = V.new
p v.insert(2, 9, 8)

class E
  def insert(*args, &blk) = arr.insert(*args, &blk)
  def arr = (@arr ||= [1, 2, 3])
end
p E.new.insert(1, :z), E.new.insert(1, :y, :x)

class D
  def ins(*args, &blk) = arr.insert(*args, &blk)
  def sins(*args, &blk) = str.insert(*args, &blk)
  def arr = (@arr ||= [1, 2, 3])
  def str = (@str ||= +"abc")
end
d = D.new
p d.ins(-2, :q), D.new.ins(1, :a) { :ignored }, D.new.ins(5, 9)
p d.sins(1, "Z"), D.new.sins(-1, "!")
begin
  D.new.ins
rescue ArgumentError => e
  puts "ArgumentError: #{e.message}"
end
begin
  D.new.sins(1)
rescue ArgumentError => e
  puts "ArgumentError: #{e.message}"
end
f = [1].freeze
begin
  f.insert(*[0, 2], &nil)
rescue => e
  puts "#{e.class}: #{e.message}"
end

# a receiver that holds an Array or a String
def pins(o, *a, &b) = o.insert(*a, &b)
p pins([1, 2], 1, 3), pins(+"ab", 1, "c"), pins([1], -1, 5, 6), pins(+"xyz", -1, "!")
def pins2(o, &b) = o.insert(0, 9, &b)
p pins2([1]), pins2([]) 
