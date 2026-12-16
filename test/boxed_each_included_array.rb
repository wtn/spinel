# A module included into Array that defines each, each_with_index or
# reverse_each does not shadow Array's own: a call with an argument raises
# ArgumentError, and one with a block walks the Array.
module M; def each(*a) = a.size; def each_with_index(*a) = :m_ewi; def reverse_each(*a) = :m_rev; end
class Array; include M; end
def f(o) = o.each(1)
x = [[1], 5][ARGV.size]
begin; p f(x); rescue ArgumentError => e; p e.message; end
begin; p x.each_with_index(1) { }; rescue ArgumentError => e; p e.message; end
begin; p x.reverse_each(1) { }; rescue ArgumentError => e; p e.message; end
begin; p [1].each_with_index(1) { }; rescue ArgumentError => e; p e.message; end
p x.each_with_index { |a, i| a }
p x.reverse_each { |a| a }
h = [{a: 1}, 5][ARGV.size]
begin; p h.each(1); rescue ArgumentError => e; p e.message; end
p([1].each(1)) rescue p $!.class
p(x.each(1)) rescue p $!.class
p(x.each { |v| v })
p(x.each(1) { |v| v }) rescue p $!.class
p([1].each { |v| v })
