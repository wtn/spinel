# A map or select a class makes with define_method: to_enum(:map) stored
# in a local, then walked with each, runs the program's method. An Array,
# Hash or Range receiver, written there or held in a local, runs the
# builtin's
class D
  def each_thing
    yield 1
  end
  define_method(:map) { |&b| b.call(1) }
  define_method(:select) { |&b| [b.call(2)] }
end
e = D.new.to_enum(:map)
e.each { |x| p x }
s = D.new.enum_for(:select)
p s.each { |x| x * 10 }

l = [1, 2, 3].to_enum(:map)
p l.each { |x| x * 2 }
a = [1, 2, 3]
la = a.to_enum(:map)
p la.each { |x| x * 2 }
h = { a: 1, b: -1 }
hs = h.enum_for(:select)
p hs.each { |_k, v| v > 0 }
rs = (1..6).to_enum(:select)
p rs.each { |x| x.even? }

# a parameter named like a top-level local that holds an Array is the
# argument passed, here a D
q = [0]
p q
def run_map(q)
  pe = q.to_enum(:map)
  pe.each { |x| p x }
end
run_map(D.new)
