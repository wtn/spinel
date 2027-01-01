# A Method of a top-level def is one method however it is captured, names its receiver's class, and is private at main.
def who = self.to_s
def five(a, b = 2) = a
public def open = :open

class K
  F = method(:who)
  def self.take = method(:who)
  def f = method(:who)
  def g = self.method(:who)
end
p K::F == K::F.receiver.method(:who), K.take == K.method(:who), K.take.eql?(K::F), K.take.hash == K.method(:who).hash
k = K.new
p k.f == k.method(:who), k.g == k.f, k.f == K.new.f, { k.f => 1 }[k.method(:who)]
p k.f.unbind == k.method(:who).unbind
puts k.f.inspect.sub(/ \S+:\d+>/, ">"), k.f.unbind.inspect.sub(/ \S+:\d+>/, ">")

# a method_missing does not take the name of a top-level def
class Ghost
  def method_missing(name, *args) = [name, args]
  def respond_to_missing?(*) = true
  def take = self.method(:five)
  def to_s = "ghost"
end
g = Ghost.new
p g.take.arity, g.take.call(1), g.take.parameters, g.method(:nothing).arity, g.nothing(3)

# public_method does not find a private def
def refused
  yield
rescue NameError => e
  puts e.message.sub(/0x\h+/, "0x0")
  p e.name
end
begin
  public_method(:who)
rescue NameError => e
  puts e.message.sub(/0x\h+/, "0x0")
end
refused { public_method(:who) }
refused { self.public_method("five") }
[1].each { |i| p((public_method(:who) rescue i)) }
take = -> { public_method(:who) }
p((take.call rescue :private), public_method(:open).call, method(:who).call)
