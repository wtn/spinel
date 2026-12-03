# spinel: int64
# An Integer searched for in a Float Array equals a Float element exactly:
# 2**53 + 1 is not 2.0**53, though converting it to a double gives 2.0**53
m = 2**53 + 1
a = [2.0**53]
p a.count(m), a.include?(m), a.index(m), a.rindex(m), a.count(2**53)
b = [9007199254740993.0, 1.0, 3.5]
p b.count(m), b.include?(1), b.index(1), b.count(1)
c = [1.0, 2.0, 1.0]
p c.count(1), c.include?(2), c.index(2), c.delete(1), c
d = [2.0**60]
p d.include?(2**60), d.include?(2**60 + 1), d.count(2**60 - 1), d.find_index(2**60)
p [2.0**53].delete(m), [-0.0].count(0), [1.5].include?(1)
e = [1.5, 2.0**53, 4.0]
p e.any?(m), e.all?(m), e.none?(m), e.one?(2**53), e.find_index(m), e.rindex(2**53)
o = [4, nil][0]
p e.include?(o), e.index(o), e.count(o)
z = [1.0, nil, 2.0**53]
p z.include?(m), z.count(m), z.index(m), z.include?(2**53), z.count(nil)
w = [2.0**62]
p w.include?(2**62), w.include?(2**62 + 1), w.include?(9223372036854775807)
p w.delete(9223372036854775807), w.delete(2**62), w
bx = [m, "x"][0]
p e.index(bx), e.rindex(bx), e.include?(bx), e.dup.delete(bx), e.count(bx)
k = ARGV.size
bd = [[1.0, 2.0**53, 2.0], "x"][k]
p bd.delete(m), bd.index(m), bd.include?(m), bd
bd = [[1.0, 2.0**53, 2.0], "x"][k]
p bd.count(m), bd.rindex(m), bd.find_index(m), bd.any?(m), bd.none?(m), bd.count(2**53), bd.delete(2**53), bd
mb = [m, "y"][k]
bd = [[1.0, 2.0**53, 2.0], "x"][k]
p bd.delete(mb), bd.index(mb), bd.include?(mb), bd.count(mb), bd.rindex(mb), bd
g = 2**70
h = 2**70 + 1
b = [[1.0, 2.0**70, 2.0**70], "x"][k]
p b.index(g), b.rindex(g), b.include?(g), b.count(g), b.index(h), b.count(h), b.delete(h)
p b.delete(g), b
gb = [g, "y"][k]
b = [[1.0, 2.0**70], "x"][k]
p b.index(gb), b.include?(gb), b.count(gb), b.delete(gb), b
c = [1.0, 2.0**70, 3.0]
hb = [h, "s"][k]
p c.index(gb), c.rindex(gb), c.include?(gb), c.count(gb), c.index(hb), c.count(hb), c.delete(hb), c.delete(gb), c
