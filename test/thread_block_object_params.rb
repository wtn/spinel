# A Thread block's parameter takes the class of Thread.new's argument when
# the argument is an object of a program class or an IO.
require "socket"

class Box
  attr_accessor :n

  def initialize(n)
    @n = n
  end

  def twice
    @n * 2
  end
end

class BigBox < Box
  def twice
    @n * 20
  end
end

class Other
  def twice
    "other"
  end
end

class Failure < StandardError
  def initialize(rule)
    super("failed: #{rule}")
    @rule = rule
  end
  attr_reader :rule
end

Point = Struct.new(:x, :y)

class Pair
  attr_reader :a, :b

  def initialize(a, b)
    @a = a
    @b = b
  end

  def sum
    @a + @b
  end
end

def twice_of(box)
  box.twice
end

def send_line(io, text)
  io.write(text)
  io.close
end

# one argument, by each constructor
p Thread.new(Box.new(1)) { |b| twice_of(b) }.value
p Thread.start(Box.new(2)) { |b| b.twice }.value
p Thread.fork(Box.new(3)) { |b| b.twice }.value

# the object is the caller's
box = Box.new(4)
Thread.new(box) { |b| b.n += 1 }.join
p box.n
p Thread.new(box) { |b| b.equal?(box) }.value

# an IO
r, w = IO.pipe
Thread.new(w) { |io| send_line(io, "piped") }.join
p r.read
r.close

server = TCPServer.new("127.0.0.1", 0)
client = TCPSocket.new("127.0.0.1", server.addr[1])
Thread.new(server.accept, "hello") { |sock, text| send_line(sock, text) }.join
p client.read
client.close
server.close

# several arguments, more of them than parameters, and fewer
p Thread.new(Box.new(5), BigBox.new(6), 7) { |a, b, n| [a.twice, b.twice, n] }.value
p Thread.new(Box.new(8), Box.new(9)) { |a| a.twice }.value
p Thread.new(Box.new(10), 1, 2) { |a, i| [a.twice, i] }.value
p Thread.new(Box.new(11)) { |a, b| [a.twice, b] }.value
p Thread.new { |a| a }.value

# a splat, a rest and an optional parameter
boxes = [Box.new(12), Box.new(13)]
p Thread.new(*boxes) { |a, b| [a.twice, b.twice] }.value
p Thread.new(Box.new(14), Box.new(15)) { |a, *rest| [a.twice, rest.size] }.value
p Thread.new(Box.new(16)) { |a, b = Box.new(17)| [a.twice, b.twice] }.value

# a subclass, and nil, where the class is the parent's
[Box.new(18), BigBox.new(19)].each { |b| p Thread.new(b) { |x| x.twice }.value }
maybe = ARGV.empty? ? nil : Box.new(20)
p Thread.new(maybe) { |b| b.nil? }.value
p Thread.new(maybe) { |b| b&.twice }.value
p(Thread.new(maybe) { |b|
  begin
    b.twice
  rescue NoMethodError => e
    e.message
  end
}.value)

p(Thread.new(ARGV.empty? ? nil : $stdin) { |io|
  begin
    io.read
  rescue NoMethodError => e
    e.message
  end
}.value)

# a class of two Integers that nothing writes after initialize
p Thread.new(Pair.new(1, 2)) { |v| v.sum }.value
p Thread.new(Pair.new(3, 4)) { |v| f = lambda { v = Pair.new(5, 6) }; f.call; v.sum }.value
p Thread.new(ARGV.empty? ? nil : Pair.new(7, 8)) { |v| v.nil? }.value

# one name at two sites, with another class at each
def start_box = Thread.new(Box.new(21)) { |v| v.twice }.value
def start_other = Thread.new(Other.new) { |v| v.twice }.value
p start_box, start_other
p Thread.new(Box.new(22)) { |v| v.twice }.value
p Thread.new(Other.new) { |v| v.twice }.value
p Thread.new(Point.new(1, 2)) { |v| v.x + v.y }.value

# one block for arguments of different classes
[Box.new(23), Other.new].each { |v| p Thread.new(v) { |x| x.twice }.value }

# the parameter written in the block
p Thread.new(Box.new(24)) { |b| b = Box.new(25) if b.n == 24; b.twice }.value
p Thread.new(Box.new(26)) { |b| b = nil; b }.value
p Thread.new(Box.new(27)) { |b| b = b.twice; b }.value
p Thread.new(Box.new(28)) { |b| b = Other.new; b.twice }.value

# the parameter captured by a block and by a lambda
p Thread.new(Box.new(29)) { |b| [1, 2].map { |i| b.twice + i } }.value
p Thread.new(Box.new(30)) { |b| f = lambda { b.n += 1; b.twice }; f.call; f.call }.value
p Thread.new(Box.new(31)) { |b| Thread.new(b) { |c| c.twice }.value }.value

# an exception of the program's, and one of the runtime's
p Thread.new(Failure.new("r1")) { |e| [e.class, e.message, e.rule] }.value
caught = begin
  Integer("x")
rescue => e
  e
end
p Thread.new(caught) { |x| x.class }.value

# a proc passed as the block
pr = proc { |b| b.twice }
p Thread.new(Box.new(32), &pr).value
p Thread.new(Other.new, &pr).value

# the argument stays alive while the thread allocates
threads = 4.times.map do |i|
  Thread.new(Box.new(i)) do |b|
    s = +""
    200.times { |k| s << "x#{k}" * 5 }
    [b.n, s.size]
  end
end
p threads.map(&:value)
