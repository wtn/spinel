# The default runs a collection and reuses the memory that it frees, before
# the patterns take the values of the arguments.
def sweep(list = nil)
  list&.clear
  GC.start
  @keep = Array.new(400) { |j| [j, j] }
  1
end
def pair(i) = ["a#{i}", [i, "b#{i}"]]
def check(name)
  seen = Array.new(5) { |i| yield(i) == ["a#{i}", i, "b#{i}", "a#{i}", i, "b#{i}"] }
  p [name, seen.uniq]
end

def direct((a, (b, c)), e = sweep, (x, (y, z))) = [a, b, c, x, y, z]
def keywords((a, (b, c)), (x, (y, z)), e: sweep) = [a, b, c, x, y, z]
def anon(...) = direct(...)
def two(i) = yield(pair(i), pair(i))
def one(i) = yield([pair(i), pair(i)])
def splat(i) = yield(*[pair(i), pair(i)])
check(:method) { |i| direct(pair(i), pair(i)) }
check(:splat) { |i| direct(*[pair(i), pair(i)]) }
check(:keywords) { |i| keywords(pair(i), pair(i)) }
check(:forwarded) { |i| anon(pair(i), pair(i)) }
check(:send) { |i| send(:direct, pair(i), pair(i)) }
check(:method_object) { |i| method(:direct).call(pair(i), pair(i)) }
check(:method_proc) { |i| method(:direct).to_proc.call(pair(i), pair(i)) }

body = proc { |(a, (b, c)), (x, (y, z)), e = sweep| [a, b, c, x, y, z] }
strict = ->((a, (b, c)), (x, (y, z)), e = sweep) { [a, b, c, x, y, z] }
check(:yield_two) { |i| two(i, &body) }
check(:yield_one) { |i| one(i, &body) }
check(:yield_splat) { |i| splat(i, &body) }
check(:proc) { |i| body.call(pair(i), pair(i)) }
check(:proc_spread) { |i| body.call([pair(i), pair(i)]) }
check(:lambda) { |i| strict.call(pair(i), pair(i)) }
check(:instance_exec) { |i| instance_exec(pair(i), pair(i), &body) }
check(:map) { |i| [[pair(i), pair(i)]].map(&body)[0] }
check(:hash) { |i| { pair(i) => pair(i) }.map(&body)[0] }
check(:inject) { |i| [pair(i)].inject(pair(i), &body) }
check(:each_with_index) { |i| r = nil; [[pair(i), pair(i)]].each { |v| [v].each { |q| r = body.call(q) } }; r }

class Holder
  def sweep = (GC.start; @keep = Array.new(400) { |j| [j, j] }; 1)
  define_method(:defined) { |(a, (b, c)), (x, (y, z)), e = sweep| [a, b, c, x, y, z] }
  def initialize((a, (b, c)), (x, (y, z)), e = sweep) = @r = [a, b, c, x, y, z]
  attr_reader :r
end
class Below < Holder
  def initialize(*) = super
end
holder = Holder.new(pair(0), pair(0))
check(:define_method) { |i| holder.defined(pair(i), pair(i)) }
check(:new) { |i| Holder.new(pair(i), pair(i)).r }
check(:super) { |i| Below.new(pair(i), pair(i)).r }
check(:fiber) { |i| Fiber.new(&body).resume(pair(i), pair(i)) }
check(:thread) { |i| Thread.new(pair(i), pair(i), &body).value }

# the Array that the block takes loses its elements in the default
list = nil
check(:cleared) do |i|
  list = [pair(i), pair(i)]
  [list].map { |(a, (b, c)), (x, (y, z)), e = sweep(list)| [a, b, c, x, y, z] }[0]
end
check(:cleared_keyword) do |i|
  list = [pair(i), pair(i)]
  [list].map { |(a, (b, c)), (x, (y, z)), e: sweep(list)| [a, b, c, x, y, z] }[0]
end
check(:cleared_post) do |i|
  list = [pair(i), pair(i)]
  [list].map { |(a, (b, c)), e = sweep(list), (x, (y, z))| [a, b, c, x, y, z] }[0]
end
check(:cleared_splat) do |i|
  list = [["a#{i}", i, "b#{i}"], ["a#{i}", i, "b#{i}"]]
  [list].map { |(a, *b), (*x, y), e = sweep(list)| [a, *b, *x, y] }[0]
end

# to_ary runs after the default, and its own collection leaves the other argument
class Row
  def initialize(i) = @i = i
  def to_ary
    GC.start
    @keep = Array.new(400) { |j| [j, j] }
    ["a#{@i}", ["#{@i}".to_i, "b#{@i}"]]
  end
end
check(:to_ary) { |i| direct(Row.new(i), Row.new(i)) }
check(:to_ary_first) { |i| direct(Row.new(i), pair(i)) }
check(:to_ary_cleared) do |i|
  list = [Row.new(i), Row.new(i)]
  [list].map { |(a, (b, c)), (x, (y, z)), e = sweep(list)| [a, b, c, x, y, z] }[0]
end
