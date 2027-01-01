# a Method kept as a block takes what a yield passes: nil, a String, a Float
class Kept
  def initialize(&b) = @b = b
  def pass(v) = run(v, &@b)
  def none = run(nil, &@b)
  def text = say(&@b)
  def local = (b = @b; say(&b))
  def nested = outer(&@b)
  def each_pass = pair { |v| run(v, &@b) }
  def run(v) = yield(v)
  def say = yield("s")
  def outer(&b) = run(nil, &b)
  def pair = [yield(1), yield(nil)]
end

def wrap(x) = [x]
def kept(&b) = Kept.new(&b)

k = kept(&method(:wrap))
p k.none, k.text, k.local, k.nested, k.each_pass
p k.pass(1.5), k.pass(:a), k.pass([1]), k.pass(2)

# a Method in an ivar, a global and a Hash
class Bus
  def initialize(m) = (@m = m; @hooks = {})
  def on(name, &b) = (@hooks[name] = b; self)
  def fire(name, v) = emit(v, &@hooks[name])
  def direct = emit(nil, &@m)
  def emit(v) = yield(v)
end

def label(x) = "<#{x.inspect}>"
bus = Bus.new(method(:label)).on(:a, &method(:label))
p bus.fire(:a, nil), bus.fire(:a, 7), bus.direct

def give = yield(nil, "b")
def two(a, b) = [a, b]
$two = method(:two)
p give(&$two)

# a direct call beside the kept one
def square(x) = x * x
p kept(&method(:square)).pass(5), square(3)

class Base
  def tag(x) = [:base, x]
  def keep = Kept.new(&method(:tag))
end
class Sub < Base
  def tag(x) = [:sub, x]
end
p Base.new.keep.none, Sub.new.keep.none
