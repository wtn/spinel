# a for over an Array with a gap a write past the end left binds nil there
ga = [1]; ga[2] = 3
for x in ga; p x; end
for a, b in ga; p a, b; end
fa = [1.5]; fa[2] = 2.5
for f in fa; p f, f.nil?; end
for g, h in fa; p g; end
sa = ["a"]; sa[2] = "c"
for s, t in sa; p s, t; end
for s2 in sa; p s2; end
plain = [1, 2]
sum = 0
for y in plain; sum += y; end
p sum
def walk(l)
  for z in l
    p z
  end
end
walk(ga)
for x, in ga; p x; end
