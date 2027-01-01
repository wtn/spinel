# merge with several arguments on a value that is a Hash or the program's own
# object: the object's merge runs once with them all, and a Hash takes each.
class Own
  def merge(*a) = (puts "ran"; [:own, a])
end
class Pair
  def merge(a) = (puts "pair"; self)
  def merge!(a) = (puts "pair!"; self)
end
class ToH
  def to_hash = {t: 1}
end
def h(k) = (puts k; {k => 1})

base = {a: 1}
[Own.new, base].each { |x| p x.merge(1, 2) } rescue p $!.class
[Own.new, base].each { |x| p x.merge({b: 2}, {a: 3}, {"c" => 4}) }
[Own.new, base].each { |x| p x.merge(h(:x), h(:y)) }
[Own.new, base].each { |x| p x.merge({b: 2}, c: 3) }
p [base, Own.new][0].merge({b: 2}, ToH.new)
p base
[nil, "s"].each { |x| p((x.merge({b: 2}, {c: 3}) rescue $!.class)) }

[Pair.new, base].each { |x| p((x.merge({b: 2}, {c: 3}) rescue $!.class)) }
[Pair.new, {d: 1}].each { |x| p((x.merge!({b: 2}, {c: 3}) rescue $!.class)) }
p((Pair.new.merge({b: 2}, {c: 3}) rescue $!.class))
