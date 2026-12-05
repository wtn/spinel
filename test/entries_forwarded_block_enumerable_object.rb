# entries through a block forwarder on a receiver that may be a Set or an
# object of a class that includes Enumerable answers its elements, as its
# #each yields them, beside a builtin's; a class with its own entries
# answers that, and one with a #to_a and no Enumerable raises
# NoMethodError, as CRuby's does. entries runs no block.
require "set"
class Bag
  include Enumerable
  def initialize(*a) = @a = a
  def each(&b) = @a.each(&b)
end
class Own
  include Enumerable
  def each = yield(1)
  def entries = [:own]
end
class NoEnum
  def to_a = [9]
end
Pt = Struct.new(:x, :y)
def ent(o, &b) = o.entries(&b)
def try
  p yield
rescue NoMethodError => e
  puts "NoMethodError: #{e.message}"
end
[[1], { a: 1 }, Set[2, 1], Bag.new(3, 4), Own.new, Pt.new(5, 6), (1..3), NoEnum.new, nil].each do |o|
  try { ent(o) }
  try { ent(o) { |x| x } }
end
def ent0(o) = o.entries
p ent0([1]), ent0(Set[2]), ent0(Bag.new(3))
