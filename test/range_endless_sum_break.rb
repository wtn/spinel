# A block that breaks leaves a walk over an endless Range with the break's
# value, as it leaves Enumerable's method in CRuby.
p((1..).sum { |x| break x if x > 3; x })
p((1..).sum(10) { |x| break 7 if x > 2; x })
r = (1..).sum { |x| break :done if x > 4; x * 2 }
p r
p((1..4).sum { |x| x * 2 })
p((1..).inject { |a, x| break a if x > 3; a + x })
p((1..).inject(0) { |a, x| break a if x > 3; a + x })
p((1..).reduce { |a, x| break a if x > 3; a + x })
p((1..).reduce(0) { |a, x| break a if x > 3; a + x })
p((1..).select { |x| break x * 5 if x > 2; true })
p((1..).filter { |x| break x * 5 if x > 2; true })
p((1..).find_all { |x| break x * 5 if x > 2; true })
p((1..).reject { |x| break x * 5 if x > 2; false })
p((1..).filter_map { |x| break x * 5 if x > 2; x })
p((1..).each_with_object([]) { |x, m| break m if x > 2; m << x })
p((1..).each_slice(2) { |s| break s if s[0] > 4 })
p((1..).each_cons(2) { |s| break s if s[0] > 4 })
p((1..).each_entry { |x| break x if x > 4 })
p((1..).any? { |x| break 5 if x > 2; false })
