# one? with a block ends at the second true value, so an endless source ends.
p (1..).one? { |x| true }
p (1..).each.one? { |x| x > 2 }
p (1..).each_with_index.one? { |x| true }
p (1..).lazy.one? { |*x| true }
p (1..).lazy.one?(&->(*x) { true })
p (1..).each_with_index.lazy.one? { |*x| true }
p 1.step.one? { |x| true }

seen = []
p [1, 2, 3, 4].each.one? { |x| seen << x; x > 1 }
p({ a: 1, b: nil, c: 3, d: 4 }.one? { |k, v| seen << k; v })
p [3, nil].each.one? { |x| seen << x; x }
p seen
