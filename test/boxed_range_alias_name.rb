# a second name of a Range's method, called on a boxed Range
class Range
  alias pretty inspect
  alias total sum
  alias head first
  alias m2 map
  alias gb group_by
  alias es each_slice
  alias srt sort
  alias rd reduce
  alias tk take
end
x = [(1..4), 1].first
p x.pretty
p x.total, x.total(0.5), x.total { |v| -v }
p x.head, x.head(2)
p x.m2 { |v| v * 2 }, x.m2.to_a
p x.gb { |v| v.odd? }
p x.es(2).to_a
p x.srt { |a, b| b <=> a }
p x.rd(:+), x.tk(2)
r = (1..4)
p r.total, r.m2 { |v| v * 2 }, r.srt
s = [("a".."c"), 1].first
p s.pretty, s.head, s.m2 { |v| v * 2 }
f = [(1.0..2.0), 1].first
p f.pretty, f.head
class Rs < Range; end
o = Rs.new(1, 3)
p o.total, [o, 1].first.total
