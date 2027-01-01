# A method of Object under a builtin's name, called with arguments on a value whose type is found at run time.
class Object
  def times(*args) = [:times, args]
  def first(*args) = [:first, args]
  def last(n) = [:last, n]
  def values_at(*args) = [:values_at, args]
  def split(sep = nil) = [:split, sep]
  def key?(key) = [:key?, key]
  def has_key?(key) = key.nil?
  def member?(item) = "member #{item}"
  def cover?(*args) = [:cover?, args]
  def round(*args) = [:round, args]
  def fetch(*args) = args.size
end

class Own; end

class Keyed
  def key?(key) = [:keyed, key]
  def times(*args) = [:own_times, args]
end

def try(label)
  puts "#{label}: #{yield.inspect}"
rescue => e
  puts "#{label}: #{e.class}, #{e.message}"
end

one = [1]
none = []
values = {
  int: 4, float: 1.5, string: "ab", symbol: :s, array: [1, 2, 3], hash: {1 => 2}, range: 1..3, strings: "a".."c",
  nil: nil, own: Own.new, keyed: Keyed.new,
}
values.each do |name, v|
  try("#{name} times(*a, *b)") { v.times(*one, *one) }
  try("#{name} times(*a, 7, *b)") { v.times(*one, 7, *none) }
  try("#{name} first(1)") { v.first(1) }
  try("#{name} first(*a, *b)") { v.first(*one, *none) }
  try("#{name} last(2)") { v.last(2) }
  try("#{name} values_at(1)") { v.values_at(1) }
  try("#{name} split") { v.split("b") }
  try("#{name} key?(1)") { v.key?(1) }
  try("#{name} has_key?(1)") { v.has_key?("x") } unless name == :hash
  try("#{name} member?(1)") { v.member?(1) }
  try("#{name} cover?(2)") { v.cover?(2) }
  try("#{name} round(1, 2, 3)") { v.round(1, 2, 3) }
  try("#{name} fetch(*a, *b)") { v.fetch(*one, *none) }
end

# each argument is evaluated once, in order
$seen = []
def note(x) = $seen.push(x) && [x]
w = [Own.new, 3][none.size]
p w.first(*note(1), $seen.size, *note(2)), $seen
p w&.first(*one, *one), values[:nil]&.first(*one, *one)
try("a block") { w.times(*one, *one) { 1 } }

# a module which Object does not include gives Object no method
module Apart
  def min(*args) = [:apart, args]
end
class Holder
  include Apart
end
module Aside
  def max(*args) = [:aside, args]
end
Holder.include(Aside)
module Within
  def sum(*args) = [:within, args]
end
Holder.class_eval { include Within }
p Holder.new.min(*[1, 2], *[3]), Holder.new.max(*[1, 2], *[3])
n = 5
pair = [2, 3]
[-> { n.min(*pair, *pair) }, -> { n.max(*pair, *pair) }, -> { n.sum(*pair, *pair) }].each do |call|
  call.call
rescue NoMethodError => e
  puts e.message
end
