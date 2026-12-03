# A class-body macro whose define_method runs in a loop over its arguments,
# as ActiveSupport's `delegate *names, to:` does: on a reopened Module and
# as a class method, each method reads the loop parameter's own value.
class Module
  def delegate(*names, to:)
    names.each do |name|
      define_method(name) { |*args| send(to).public_send(name, *args) }
    end
  end
  def pairs(*xs)
    [:get, :has].each do |k|
      xs.each { |x| define_method("#{k}_#{x}") { [k, x] } }
    end
  end
  def nest(*xs) = xs.each { |x| define_method(x) { [1, 2].map { |i| "#{x}#{i}" } } }
  def idx(*xs) = xs.each_with_index { |x, i| define_method(x) { i * 10 } }
end
User = Struct.new(:name, :email) do
  def greet(g, punct = "!") = "#{g}, #{name}#{punct}"
end
class Account
  delegate :name, :email, to: :user
  delegate :greet, to: :user
  pairs :a, :b
  nest :p, :q
  idx :i0, :i1, :i2
  attr_reader :user
  def initialize(user) = @user = user
end
class Other
  delegate :size, :first, to: :items
  def items = [3, 4, 5]
end
a = Account.new(User.new("ann", "ann@example.com"))
p [a.name, a.email]
p a.greet("hi"), a.greet("yo", "?")
p a.get_a, a.has_b, a.get_b
p a.p, a.q
p [a.i0, a.i1, a.i2]
o = Other.new
p [o.size, o.first]
p Account.instance_method(:name).owner, a.respond_to?(:email)

class Ledger
  def self.forward(*names, to:)
    names.each do |name|
      define_method(name) { send(to).public_send(name) }
    end
  end
  forward :name, :email, to: :owner
  def owner = User.new("bo", "bo@example.com")
end
l = Ledger.new
p [l.name, l.email]

# the forwarder ActiveSupport writes: the rest and the block handed on
class Module
  def fwd(*names, to:) = names.each { |n| define_method(n) { |*args, &blk| send(to).public_send(n, *args, &blk) } }
end
class Bag
  fwd :push, :concat, :each_slice, to: :arr
  def arr = (@arr ||= [1, 2, 3])
end
p Bag.new.push(9), Bag.new.push(4, 5), Bag.new.concat([6]), Bag.new.each_slice(2).to_a
Bag.new.each_slice(2) { |s| p s }

# `defined?` of the loop's local asks what it is: a local
class Module
  def asks(*names) = names.each { |n| define_method(n) { [defined?(n), defined?(n.to_s), n] } }
end
class Q
  asks :qa
  [:qb].each { |n| define_method(n) { defined?(n) } }
end
p Q.new.qa, Q.new.qb

# the same of a Hash literal's pairs, unrolled in the class body
class QH
  { e: 1, f: "s" }.each { |k, v| define_method(k) { [defined?(k), defined?(v), k, v, defined?(v.to_s), defined?(k).frozen?] } }
end
p QH.new.e, QH.new.f
