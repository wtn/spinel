# a chain of captures as a key's value binds each name, the innermost a plain name
Pt = Struct.new(:x)
p [5].map { |v| case v; in Pt[x: u => v => w] then [u, v, w]; else :no; end }
p [Pt.new(2), 5].map { |v| case v; in Pt[x: u => v => w] then [u, v, w]; else :no; end }
h = {a: 1}
case h
in {a: u => v => w} then p [u, v, w]
end
case {a: "s", b: [1]}
in {a: u => v => w, b: x => y => z} then p [u, v, w, x, y, z]
end
case {a: 3}
in {a: Integer => v => w} then p [v, w]
end

D = Data.define(:x)
case D.new(x: "d")
in D(x: u => v => w) then p [u, v, w]
end
case [1, {k: 2}][1]
in {k: a => b => c => d} then p [a, b, c, d]
end
