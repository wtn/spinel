# chunk_while and slice_when on a Range with no end, with a literal
# block or a block pass, answer an Enumerator that walks the Range as it is
# pulled: first(n), first and take(n) end the walk. The member Array the
# Range route builds has no end ("cannot convert endless range to an
# array"). A Range with an end and an Array call what they did.
def t = (yield rescue [$!.class, $!.message])
p t { (1..).chunk_while { |x, y| y != x + 1 }.first(2) }
p t { (1..).slice_when { |x, y| y > x }.first(3) }
p t { (1..).chunk_while { |x, y| y % 3 != 1 }.take(2) }
b = proc { |x, y| y != x + 1 }
sw = proc { |x, y| y % 4 == 1 }
p t { (1..).chunk_while(&b).first(2) }
p t { (1..).slice_when(&sw).take(2) }
p t { (3..).slice_when { |x, y| y % 3 == 0 }.first(2) }
p t { (1..).chunk_while { |x, y| y != x + 1 }.first }
e = (2..).chunk_while { |x, y| y % 2 == 1 }
p e.first(2), e.class
p (1..6).chunk_while { |x, y| y == x + 1 }.to_a
p (1..5).slice_when { |x, y| y.odd? }.to_a
p [1, 2, 4].chunk_while { |x, y| y == x + 1 }.to_a
# Through a method that passes its block on, the receiver a value of
# several classes (an Integer, Float or Symbol Range, a step Enumerator, an
# Array), and on a large Range, whose walk stops at first.
def cw(o, &b) = o.chunk_while(&b)
def sw(o, &b) = o.slice_when(&b)
p t { cw(1..1) { |x, y| true }.to_a }
p t { cw(1...1) { |x, y| true }.to_a }
p t { cw(1.0..3.0) { |x, y| true }.to_a }
p t { sw(1..) { |x, y| y % 3 == 0 }.first(2) }
p t { sw((1..10).step(3)) { |x, y| true }.to_a }
p t { cw(:a..:e) { |x, y| y != :c }.to_a }
p t { e = sw(1..6) { |x, y| y.odd? }; [e.to_a, e.map(&:sum), e.size] }
p t { k = 2; cw(1..9) { |x, y| y % k != 0 }.to_a }
p t { [(1..4), [1, 2]].map { |o| sw(o) { |x, y| y.even? }.to_a } }
p sw(1..10**8) { |x, y| y % 5 == 0 }.first
p (1..10**8).chunk_while { |x, y| y % 4 != 0 }.first(2)
p t { (1.0..3.0).slice_when { |x, y| true }.first }
p (1..20_000).slice_when { |x, y| y % 10_000 == 0 }.map(&:size)
