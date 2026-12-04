# A method's block passed on to chunk_while and slice_when over a Range or a
# Hash: they run over its items as over its Array, when the Enumerator is
# forced after the method has returned or at once.
def cw(o, &b) = o.chunk_while(&b)
def sw(o, &b) = o.slice_when(&b)
def an(o, &) = o.slice_when(&)
def ta(o, &b) = o.chunk_while(&b).to_a
def fi(o, &b) = o.slice_when(&b).first
p cw(1..6) { |x, y| y.odd? }.to_a
p sw(1..6) { |x, y| y.odd? }.to_a
p an(1..7) { |x, y| y % 3 == 0 }.to_a
p ta(1...6) { |x, y| y == x + 1 }
p fi(1..6) { |x, y| y.odd? }
p cw("a".."e") { |x, y| y != "c" }.to_a
e = sw(1..4) { |x, y| y.even? }
p e.to_a, e.to_a.size
pr = proc { |x, y| y > x + 1 }
p sw(1..3, &pr).to_a
p cw({ a: 1, b: 2, c: 4 }) { |x, y| y[1] == x[1] + 1 }.to_a
p sw({ a: 1, b: 2 }) { |x, y| true }.to_a
