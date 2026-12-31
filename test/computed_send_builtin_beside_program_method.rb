# A send of a name read at run time to a builtin value calls the builtin's own
# method where the program defines a method of the name that takes other
# arguments or a block, and the program's object keeps its own.
module M
  def self.b(r) = r
  def self.size(q, w) = q
  def self.include?(q, w) = q
end

class K
  def self.first = yield(3)
  def self.last = yield(4)
  def self.compact = yield(5)
  def self.message = yield(6)
  def self.lazy = :ign
  def self.frozen? = yield(7)
end

class Q
end

class N
  def method_missing(m, *a) = yield(m)
  def respond_to_missing?(m, priv = false) = true
end

def plain(o, m) = o.send(m)
def other(o, m) = o.public_send(m)
def under(o, m) = o.__send__(m)
def bound(o, m) = o.method(m).call
def safe(o, m) = o&.send(m)
def with(o, m, a) = o.send(m, a)
def block(o, m) = o.public_send(m) { |v| [v] }

p plain("abc", :b), other("abc", :size), under([1, 2], :size), bound("ab", :size), safe({ a: 1 }, :size)
p with("abc", :include?, "b"), with([1, 2], :include?, 3), with(1..4, :include?, 2)
p "abc".send([:b, :size].last), "abc".respond_to?(:size)

p block([1, 2], :first), block(K, :first)
p block([1, 2], :last), block(K, :last)
p block([1, nil], :compact), block(K, :compact)
p block(RuntimeError.new("e"), :message), block(K, :message)
[[1, 2], 5..6].each { |o| p block(o, :first) }

def ignored(o, m) = o.public_send(m) { |v| [v] }
p ignored(K, :lazy)

def query(o, m) = o.public_send(m) { |v| [v] }
p query(Q.new, :frozen?)

def missing(o, m) = o.public_send(m) { |v| [v] }
p missing(N.new, :last), missing(N.new, :first)

# A top-level method and a block a builtin does not take
def include?(r) = yield(r)
def key?(r) = yield(r)
def take(r) = yield(r)
def pick(o, m) = o.send(m, 1) { |v| v + 1 }
[[3, 1], 1..3].each { |o| p pick(o, [:include?, :size][0]) }
[{ 1 => 2 }, { "a" => 2 }].each { |o| p pick(o, [:key?, :size][0]) }
def rest(m) = (1..4).__send__(m, 1) { |*v| break [:b, v] }
p rest([:take, :size][0])

# An index with a block, which an Array alone has
class Shelf
  def self.index(r) = yield(r)
end
def at(o, m)
  p o.public_send(m) { |v| v == 2 }
rescue NoMethodError => e
  p e.name
end
[5, :a, nil, [1, 2]].each { |o| at(o, [:index, :size][0]) }
