# A delegator forwards to_s, inspect, !~, === and <=> to its target, as
# Delegator's Kernel copy leaves them undefined: puts, interpolation and p
# show the target
require "delegate"

class Pt
  def initialize(x) = @x = x
  def to_s = "Pt(#{@x})"
  def inspect = "#<Pt #{@x}>"
  def <=>(other) = @x <=> other.x
  def x = @x
end

d = SimpleDelegator.new(Pt.new(3))
puts d
puts "#{d}"
p d
puts d.to_s, d.inspect
p d <=> Pt.new(5)
p d.hash == d.__getobj__.hash

s = SimpleDelegator.new("bob")
puts s
p s
p s !~ /z/
p s === "bob"
p String === s

class Loud < SimpleDelegator
  def to_s = "L:" + super
  def inspect = "I:" + super
end
l = Loud.new(Pt.new(1))
puts l
p l
puts [l, s].join(",")

a = SimpleDelegator.new([1, 2])
puts a.to_s
p a
p [s, d]
s.__setobj__("amy")
puts s

# before a target is assigned, to_s and inspect are Kernel's
class Early < SimpleDelegator
  def initialize(o)
    @early = [to_s.start_with?("#<Early"), inspect.start_with?("#<Early")]
    super
  end
  attr_reader :early
end
e = Early.new("zed")
p e.early
puts e

# no =~ of its own: the delegator does not answer for a target without one
[3, [1], {a: 1}, nil, 1.5, Object.new, "abc", :abc].each do |t|
  d = SimpleDelegator.new(t)
  p d.respond_to?(:=~) == t.respond_to?(:=~)
  p((d.method(:=~) rescue $!.class) == NameError) unless t.respond_to?(:=~)
end
