# A send of a name read at run time hands its block to a class method or a
# top-level method whose name is also a builtin's that ignores a block
# (String#b, Array#first, Array#size).
module X
  def self.a(r) = yield(r + 6)
  def self.b(r) = yield(r + 7)

  class << self
    def first(r)
      yield r
      yield r + 1
    end

    def size(r, &blk) = blk ? blk.call(r) : :none
  end

  def self.go(m) = send(m, 1) { |v| v * 2 }
end

class Y
  def self.last(r)
    return :none unless block_given?
    yield r
  end
end

class Z < Y
end

def b(r) = yield(r + 9)
def lazy(r) = yield(r + 10)

def value(m) = X.public_send(m, 1) { |v| v * 2 }
def called(m) = X.method(m).call(1) { |v| v * 3 }
def own(m) = __send__(m, 1) { |v| v * 2 }
def plain(m) = X.public_send(m, 1)

def returned(m)
  while true
    X.send(m, 1) { |v| return [m, v] }
  end
end

def broken(m)
  X.__send__(m, 1) { |v| break [m, v] }
end

names = %i[a b first size]
names.each { |m| p value(m), called(m), X.go(m), returned(m), broken(m) }
p own(:b), own(:lazy), plain(:size)
p %i[last].map { |m| [Z.public_send(m, 4) { |v| v + 1 }, Z.public_send(m, 4)] }

# a builtin's own method of the name still leaves the block unused
def either(o, m) = o.public_send(m, 2) { |v| break [:broke, v] }
p either([4, 5, 6], :first), either([4, 5, 6], :last), either(X, :first), either(Y, :last)

# the same where a class has a method named as an iterator
class W
  def self.map = yield(7)
end
def mapped(o, m) = o.public_send(m) { |v| [:b, v] }
p mapped([4, 5], :map), mapped(W, :map)

# a method_missing may take the block of `[]` too: its break, where the receiver is a Hash
class Missing
  def method_missing(name, *args) = block_given? ? yield(name) : name
  def respond_to_missing?(*) = true
end

def breaks(o, name) = o.public_send(name, 1) { break :broke }
p breaks({ 1 => 2 }, [:[], :max][ARGV.size])

# and the block of `rindex`: a value that has no rindex still raises
def last_of(o, name) = (o.public_send(name) { |v| v == 1 } rescue $!.class)
p [[1, 2, 1], Object.new, Time.at(0), 5].map { |o| last_of(o, [:rindex, :max][ARGV.size]) }
