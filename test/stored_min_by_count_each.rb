h = {a: 1, b: 2, c: 3}
a = [3, 1, 2]
r = (1..5)
y = [a, [5]][ARGV.size]
e1 = a.min_by(2)
p e1.each { |v| v }
e2 = a.max_by(2)
p e2.each { |v| -v }
e3 = h.min_by(2)
p e3.each { |k, v| -v }
e4 = h.max_by(2)
p e4.each { |k, v| -v }
e5 = r.min_by(2)
p e5.each { |v| -v }
e6 = r.max_by(1)
p e6.each { |v| -v }
e7 = y.min_by(2)
p e7.each { |v| v }
e8 = y.max_by(2)
p e8.each { |v| v }
e9 = a.min_by(0)
p e9.each { |v| v }
n = 2
e10 = a.max_by(n)
p e10.each { |v| v }
