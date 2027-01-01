# The Enumerable methods of a Range with a Bignum end, or of objects, read
# the members one at a time: a block that stops the walk ends the call.
b = 2**64
def t(name)
  v = yield
  puts "#{name}: #{v.inspect}"
rescue TypeError, RangeError, ArgumentError, StopIteration => e
  puts "#{name}: #{e.class}: #{e.message}"
end

r = 1..b
t("find") { [r.find { |x| x > 3 }, r.detect { |x| x % 7 == 0 }, r.find_index { |x| x > 3 }, r.find_index(5)] }
t("predicates") { [r.any? { |x| x > 3 }, r.all? { |x| x < 4 }, r.none? { |x| x > 3 }, r.one? { |x| x > 3 }] }
t("no block") { [r.any?, r.none?, r.one?, (b...b).any?, (b...b).all?, (b...b).none?, (b..b).one?] }
t("pattern") { [r.any?(3), r.all?(1..4), r.none?(Integer), r.one?(2..3)] }
t("take_while") { r.take_while { |x| x < 4 } }
t("each_slice") { [r.each_slice(2) { |a| break a }, r.each_slice(2).first(2), r.each_slice(2).size] }
t("each_cons") { [r.each_cons(2) { |a| break a }, r.each_cons(2).first(2), r.each_cons(2).size] }
t("windows") { [r.each_slice(0) { }, 1] }
t("windows without a block") { r.each_cons(0) }
t("index") { [r.each_with_index { |x, i| break [x, i] if i > 2 }, r.each_with_index.first(2), r.each_with_index.size] }
t("object") { [r.each_with_object([]) { |x, a| a << x; break a if x > 2 }, r.each_with_object([]).first(1)] }
t("entry") { [r.each_entry { |x| break x }, r.each_entry.first(2), r.each.size, r.each.next] }
t("lazy") { [r.lazy.map { |x| x * 2 }.first(2), r.lazy.select(&:even?).first(2)] }
%i[map flat_map select filter_map reject group_by partition min_by max_by minmax_by sort_by sum count to_h uniq
   drop_while cycle].each do |m|
  t(m) { r.public_send(m) { |x| x > 2 ? (break x) : [x, x] } } unless m == :sum
end
t("sum") { r.sum { |x| x > 2 ? (break x) : x } }
t("inject") { [r.inject { |a, x| a > 9 ? (break a) : a + x }, r.reduce(0) { |a, x| a > 9 ? (break a) : a + x }] }
t("no block enumerators") { %i[map select reject find find_index take_while group_by min_by].map { |m| r.public_send(m).first(2) } }
t("sizes") { %i[map select find find_index take_while drop_while group_by min_by reverse_each].map { |m| r.public_send(m).size } }
t("inspect") { [r.map, r.each_slice(2), r.reverse_each, r.each_with_index, r.find] }
t("with_index") { [r.map.with_index { |x, i| i > 1 ? (break [x, i]) : x }, r.each_slice(3).with_index.first(1)] }

t("reverse_each") { [r.reverse_each { |x| break x }, (1...b).reverse_each.first(2), (..b).reverse_each.first(2)] }
t("reverse_each short") { a = []; [(b..b + 2).reverse_each { |x| a << x }, a, (b + 1..b).reverse_each.to_a] }
t("reverse_each endless") { (b..).reverse_each { |x| break x } }
t("reverse_each float") { (1.5..b).reverse_each { |x| break x } }

t("endless") { [(b..).find { |x| x > b }, (b..).each_slice(2).first(1), (b..).map { |x| break x }, (b..).each_cons(2).size] }
t("endless to_a") { (b..).to_a }
t("beginless") { (..b).map { |x| x } }
t("short") { s = b..b + 3; [s.map { |x| x - b }, s.each_slice(3).to_a, s.each_slice(3).size, s.each_cons(9).to_a, s.each_with_index.to_a] }
t("short answers") { s = b..b + 1; [s.each_slice(2) { }, s.each_with_index { }, s.each_entry { }, s.find { false }, s.find(-> { :no }) { false }] }
t("short rest") { s = b..b + 3; [s.partition(&:even?), s.sort_by { |x| -x }, s.minmax_by { |x| -x }, s.drop(2), s.cycle(2).count, s.zip(1..4)] }

t("zip argument") { [[1, 2].zip(1..b), [1, 2, 3].zip(b..b + 1), (b..b + 1).zip(b..b + 1)] }

class K
  include Comparable
  attr_reader :v
  def initialize(v) = @v = v
  def <=>(o) = v <=> o.v
  def inspect = "K#{v}"
  def succ
    throw :out, :thrown if v == 7
    print "s#{v} "
    K.new(v + 1)
  end
end
k = K.new(1)..K.new(5)
t("K find") { k.find { |x| x.v == 2 } }
t("K include?") { [k.include?(K.new(2)), k.include?(K.new(9))] }
t("K map") { k.map { |x| print "b#{x.v} "; x.v } }
t("K slices") { [k.each_slice(2).to_a, (K.new(1)..).each_slice(2).first(1), (K.new(1)..).each_slice(2).size] }
t("K index") { [k.find_index(K.new(3)), k.find_index { |x| x.v == 9 }] }
t("K reverse") { a = []; k.reverse_each { |x| a << x }; a }
t("K endless") { (K.new(1)..).find { |x| x.v == 3 } }
t("K zip") { [1, 2].zip(k) }
t("K throw") { catch(:out) { (K.new(6)..).each_slice(5) { |x| p [:slice, x] } } }
t("K throw slices") { catch(:out) { (K.new(6)..K.new(9)).each_slice(3).to_a } }
t("K min") { (K.new(1)..).min { |x, y| y <=> x } }
t("K max") { (K.new(1)..).max { |x, y| y <=> x } }
t("K throw find") { catch(:out) { (K.new(6)..).find(-> { p :fallback }) { false } } }
t("no succ") { (Object.new.then { |o| def o.<=>(x) = 0; o.freeze; (o..o) }).map { |x| x } }

t("one?") { n = 0; [(1..9).one? { |x| n += 1; x > 2 }, n, [1, 2, 3].one? { |x| n += 1 }, n] }
