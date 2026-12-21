# A Thread block's parameter that the block or a block inside it assigns a
# value of another class.
class Box
  attr_reader :n
  def initialize(n) = @n = n
  def +(o) = n + o
  def tw = Box.new(n * 2)
end
class Oth
  def tw = "oth"
end
def each_one(x) = yield(x)

# a value a nested block's parameter holds
p Thread.new(Box.new(1)) { |b| [3].each { |z| b = z }; b }.value
p Thread.new(1) { |b| ["x"].each { |z| b = z }; b }.value
p Thread.new(1.5) { |b| [:s].each { |z| b = z }; b }.value
p Thread.new(Box.new(1)) { |b| [Oth.new].each { |q| b = q }; b.tw }.value
p Thread.new(Box.new(1)) { |b| 3.tap { |q| b = q }; b }.value
p Thread.new(Box.new(1)) { |b| each_one("y") { |q| b = q }; b }.value

# a value read from the parameter itself
p Thread.new(Box.new(4)) { |b| [1].each { b = b.n }; b }.value
p Thread.new(Box.new(4)) { |b| loop { b = b.n; break }; b }.value
p Thread.new(Box.new(4)) { |b| [1].map { b = b.n }; b }.value
m = Mutex.new
p Thread.new(Box.new(4)) { |b| m.synchronize { b = b.tw }; b.n }.value
p Thread.new(Box.new(4)) { |b| b = b.tw; [1].each { b = b.tw }; b.n }.value

# an operator write
p Thread.new(Box.new(1)) { |b| b += 1; b }.value
p Thread.new(Box.new(1)) { |b| [1].each { b += 1 }; b }.value
p Thread.new(1) { |i| 3.times { i += 1 }; i }.value

# an IO
r, w = IO.pipe
w << "piped"
w.close
p Thread.new(r) { |a| [1].each { a = a.read }; a }.value

# several parameters, an unused name, a nil write and a lambda
p Thread.new(Box.new(1), 2) { |a, b| [5].each { |z| a = b; b = z.to_s }; [a, b] }.value
p Thread.new(1) { |_b| ["u"].each { |z| _b = z }; _b }.value
p Thread.new(Box.new(1)) { |b| [1].each { b = nil }; b }.value
p Thread.new(Box.new(1)) { |b| f = -> { b }; b = "later"; f.call }.value
p Thread.new(Box.new(1)) { |b| f = ->(v) { b = v }; f.call(7); b }.value
p (1..3).map { |i| Thread.new(i) { |k| [1].each { k = "t#{k}" }; k } }.map(&:value)

# the block's own copy: the caller's variable keeps its value
b = Box.new(9)
Thread.new(b) { |x| [1].each { x = x.n }; x }.join
p b.n

p Fiber.new { |x| [1].each { x = x.n }; x }.resume(Box.new(6))
p Fiber.new { |a, b| f = -> { a + b }; a = 5; f.call }.resume(1, 2)
f = Fiber.new { |x| [1].each { x = Fiber.yield(x) }; x }
p f.resume(1), f.resume("two")
