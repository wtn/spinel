# method(name) on a call whose result is of one of several method_missing classes: the call runs once
class First
  def respond_to_missing?(name, all = false) = false
  def method_missing(name, *args) = name == :greet ? "first" : super
end
class Second
  def respond_to_missing?(name, all = false) = name == :greet
  def method_missing(name, *args) = name == :greet ? "second #{args.size}" : super
end
class Third
  def initialize(tag) = @tag = tag
  def respond_to_missing?(name, all = false) = name == :greet
  def method_missing(name, *args) = name == :greet ? "#{@tag} #{args.size}" : super
end
class Named
  def greet(*args) = "named #{args.size}"
end
Box = Struct.new(:item)
class Holder
  attr_reader :calls
  def initialize(list) = (@list = list; @calls = 0)
  def take(i) = (@calls += 1; @list[i])
  def greet_at(i) = take(i).method(:greet).call(i)
  def self.build(list, m = list[1].method(:greet)) = m.call(0, 1)
end
list = [First.new, Second.new, Third.new("third"), Named.new]
p list[1].method(:greet).call, list[2].method(:greet).call(1), list[3].method(:greet).call(1, 2)
p list.last.method(:greet).call, list.fetch(2).method(:greet).call(nil)
boxes = [Box.new(list[1]), Box.new(list[2])]
boxes.each { |box| p box.item.method(:greet).call(2.5) }
holder = Holder.new(list)
p holder.greet_at(1), holder.greet_at(2), holder.take(3).method(:greet).call, holder.calls
p Holder.build(list)
begin
  holder.take(0).method(:greet)
rescue NameError => e
  p e.class, e.message, holder.calls
end
p list[1]&.method(:greet)&.call, list[9]&.method(:greet).nil?
p [1, 2].map { |i| list[i].method(:greet).call(i) }
m = holder.take(1).method(:greet)
n = holder.take(2).method(:greet)
GC.start
p m.call, n.call("s"), m.name, n.arity, n.unbind.class, holder.calls
p [1, 2].map(&holder.take(2).method(:greet)), holder.take(2).method(:greet).to_proc.call, holder.calls
i = 0
i += 1 while i < 3 && holder.take(i).respond_to?(:greet) != list[i].method(:hash).call.nil?.!
p i
p list[1].method(:greet).receiver.equal?(list[1])
# a class below BasicObject has no #method: its method_missing takes the call
class Recorder < BasicObject
  def method_missing(name, *args) = [:recorded, name, args.size]
  def respond_to_missing?(*) = true
end
class Forwarder < BasicObject
  def initialize(object) = @object = object
  def method_missing(name, *args, &block) = @object.__send__(name, *args, &block)
end
def same(x) = x
mixed = [Recorder.new, Second.new, Forwarder.new(Named.new)]
first = mixed[0]
p first.method(:greet), mixed[0].method(:greet), mixed.first.method(:greet)
p mixed[1].method(:greet).call(1), mixed[2].method(:greet).call(1, 2)
# the Method unbound and bound again
Pair = Struct.new(:greet, :other)
pairs = [Pair.new(7, 8), Pair.new(9, 10), Second.new]
p same(pairs[0]).method(:greet).unbind.bind(same(pairs[1])).call
held = same(pairs[0]).method(:greet)
unbound = held.unbind
p unbound.bind(pairs[1]).call, unbound.bind_call(pairs[0])
# where the Method stands: nowhere for one method_missing answers
spots = [Second.new, Named.new, Recorder.new]
p same(spots[0]).method(:greet).source_location, spots[1].method(:greet).source_location.class
spot = same(spots[1]).method(:greet)
p spot.source_location == spot.unbind.source_location, spot.dup.source_location.size
loose = same(spots[0]).method(:greet).unbind
p loose.source_location, same(spots[0]).method(:greet).super_method
