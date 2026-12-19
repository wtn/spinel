# An alias of a fixed-arity Hash method in a Hash subclass, reached directly,
# through a splatted public_send and on a boxed receiver

class Mixed < Hash
  alias_method :include?, :key?
  alias_method :has?, :key?
  alias_method :peek, :[]
end

class Ints < Hash
  alias_method :include?, :key?
end

def via(o, *args)
  o.public_send(*args)
end

m = Mixed.new
m["a"] = 1
m[:b] = "two"
p m.include?("a"), m.include?(:b), m.include?("z")
p m.has?(:b), m.peek("a"), m.peek(:b)
p via(m, :include?, "a"), via(m, :include?, "z")

i = Ints.new
i["x"] = 5
p i.include?("x"), via(i, :include?, "x"), via(i, :include?, "y")

x = [m, [1], "s"][ARGV.size]
p x.include?("a")

begin
  m.include?("a", "b")
rescue ArgumentError => e
  puts e.message
end
