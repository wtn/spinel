class Range
  def endpoint; yield self.begin; end
  def twice_end = yield(self.end) + yield(self.end)
end
p((1.5..2.5).endpoint { |x| x })
p(("a".."c").endpoint { |x| x })
p((1..3).endpoint { |x| x })
p((1.5..2.5).twice_end { |x| x * 2 })
r = [(1.5..2.5), (1..2)][0]
p r.endpoint { |x| x + 1 }
