# A program's own Time#<=> decides ==, !=, <, between? and the rest, as
# Comparable does; a comparison it answers nil raises ArgumentError.
class Time
  alias_method :old_cmp, :<=>
  def <=>(o) = o.is_a?(Time) ? old_cmp(o) : nil
end
t = [Time.at(1), nil][ARGV.size]
u = [nil, Time.at(1)][ARGV.size]
p t == nil, u == nil, u != nil, t == t, t != u, u == u
p t < Time.at(2), t.between?(Time.at(0), Time.at(1)), t == 5, t === t
begin; t < 5; rescue ArgumentError => e; puts e.message; end
begin; t >= nil; rescue ArgumentError => e; puts e.message; end
p [Time.at(2), Time.at(1)].sort.map(&:to_i), [Time.at(2), Time.at(1)].min.to_i
h = { Time.at(1) => 2 }
p h[Time.at(1)], Time.at(3) - Time.at(1), Time.at(1).eql?(Time.at(1))
