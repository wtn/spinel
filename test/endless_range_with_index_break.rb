# map, select, collect and reject with_index over an endless Range, ended by break.
p (1..).map.with_index { |x, i| break x + i if i == 2 }
p (1..).select.with_index { |x, i| break x * 10 if i == 3 }
p (1..).collect.with_index { |x, i| break [x, i] if i == 1 }
p (1..).reject.with_index { |x, i| break x if i == 4 }
p [1, 2, 3].map.with_index { |x, i| x + i }
