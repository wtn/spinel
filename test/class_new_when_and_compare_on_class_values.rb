# A `when` on a local holding a Class.new class asks the class, at the top level too,
# and a boxed `<` of unrelated classes answers nil.
a = Class.new
b = Class.new(a)
c = Class.new(b)
r = case c.new
    when b then "b"
    when a then "a"
    else "none"
    end
p r
p [c.new, b.new, a.new].map { |o| case o; when c then :c; when b then :b; when a then :a; end }
x = Class.new
case x.new
when x then p 1
else p 0
end

def mk(n) = n > 5 ? 1 : Class.new { def x = 1 }
u = mk(1)
v = mk(2)
p(u < v)
p(u <= v)
p(u > v)
p(u >= v)
q = mk(3)
p(q < q)
p(q <= q)
p(mk(7) < 3)
p(mk(8) < mk(9))
