# A remove_method that leaves no method of the name: a call from a method body,
# a send, respond_to? and a list see none after it, and see the method before it.
def t
  p(yield)
rescue NameError => e
  puts e.message.sub(/ for .*/, "")
end

class Base
  def x = 1
  def w = 2
  def own = x
  def by_self = self.x
  def by_send = send(:x)
  def asked = respond_to?(:x)
  def in_block = [1].map { x }
  def self.made = new.x
  def kept = w
end
class Child < Base
  def inherited = x
end
def ask(o) = o.x
def ask_safe(o) = o&.x
class Other
  def x = :other
end
def each_use
  t { Base.new.own }
  t { Base.new.by_self }
  t { Base.new.by_send }
  t { Base.new.asked }
  t { Base.new.in_block }
  t { Base.made }
  t { Child.new.inherited }
  t { ask(Child.new) }
  t { ask_safe(Base.new) }
  t { [Other.new, Base.new].map { |o| ask(o) } }
  t { Base.new.kept }
end
each_use
class Base
  remove_method :x
end
each_use
p Base.method_defined?(:x), Base.instance_methods(false).include?(:x)

# With no call ahead of it, and two names in one statement.
class Early
  def a = 1
  def b = 2
  def ask_a = a
  def ask_b = b
  remove_method :a, "b"
end
t { Early.new.ask_a }
t { Early.new.ask_b }

# Defined again after it.
class Again
  def x = 1
  def ask = x
end
t { Again.new.ask }
class Again
  remove_method :x
end
t { Again.new.ask }
class Again
  def x = 3
end
t { Again.new.ask }

# A method behind it: the superclass's, and a module's.
class Above
  def x = :above
end
class Under < Above
  def x = :under
  def ask = x
end
t { Under.new.ask }
class Under
  remove_method :x
end
t { Under.new.ask }
module Mixed
  def x = :mixed
end
class Includes
  include Mixed
  def x = 1
  def ask = x
  remove_method :x
end
t { Includes.new.ask }

# A module's method of the name that only another class includes.
class Elsewhere
  include Mixed
end
p Elsewhere.new.x

# initialize has the builtin one behind it.
class Made
  def initialize(a) = @a = a
  def a = @a
end
p Made.new(1).a
class Made
  remove_method :initialize
end
p Made.new.a

# An accessor removed ahead of the first object.
class Named
  attr_accessor :name
  def initialize(n) = @name = n
  remove_method :name
end
named = Named.new("a")
t { named.name }
t { [Object.new, named].last.name }
p named.respond_to?(:name), named.respond_to?(:name=)
named.name = "b"
p named.instance_variable_get(:@name)
