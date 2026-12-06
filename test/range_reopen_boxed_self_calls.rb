# A method the program defines in Range runs Range methods on self for a
# Range of any kind: Integers, Floats, Strings and objects with succ answer
# as CRuby does for the forms below, which every kind answers alike.
class Ver
  include Comparable
  attr_reader :n
  def initialize(n) = @n = n
  def <=>(o) = n <=> o.n
  def succ = Ver.new(n + 1)
  def inspect = "V#{n}"
end

class Range
  def ends = [self.begin, self.end, exclude_end?]
  def firsts = [first, first(2), min, max]
  def has(x) = [cover?(x), include?(x), member?(x), self === x]
  def each_all = (r = []; each { |x| r << x }; r)
  def doubled = (r = []; reverse_each { |x| r << x }; r)
  def sizes = [count { true }, size]
  def maps = [find { true }, min_by { |x| x }, max_by { |x| x }, group_by { |x| x }.size]
end

def t(label)
  p [label, yield]
rescue => e
  p [label, e.class, e.message]
end

ver = Ver.new(1)..Ver.new(4)
[(1..5), (1...5), ("a".."e"), ("a"..."e"), ver].each_with_index do |r, i|
  t([i, :ends]) { r.ends }
  t([i, :has]) { r.has(r.begin) }
  t([i, :firsts]) { r.firsts }
  t([i, :each_all]) { r.each_all }
  t([i, :doubled]) { r.doubled }
  t([i, :maps]) { r.maps }
end
t(:float_ends) { (1.0..3.0).ends }
t(:float_has) { (1.0..3.0).has(2.0) }
t(:float_first) { (1.0..3.0).first }
t(:float_count) { (1.0..3.0).sizes }
