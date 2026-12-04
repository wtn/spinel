# public_methods(false) on a builtin value: its class's own public methods,
# as Klass.public_instance_methods(false) lists them (a builtin value has no
# singleton methods), with those a reopening of the class adds.
class String
  def shout = upcase + "!"
end

s = "bob".public_methods(false)
p s.include?(:upcase), s.include?(:shout), s.include?(:then), s.include?(:between?)
p nil.public_methods(false).sort, true.public_methods(false).sort, false.public_methods(false).sort
p [1].public_methods(false).include?(:each_slice), [1].public_methods(false).include?(:map)
p 1.public_methods(false).include?(:+), 1.public_methods(false).include?(:clamp)

def pf(o, all) = o.public_methods(all)
xs = ["s", [1], 7, 1.5, :y, nil, true, {a: 1}, (1..2), /x/, 1r, Time.now, Object.new]
xs.each { |x| p [x.class, pf(x, false).size, pf(x, nil) == pf(x, false), pf(x, true).size > pf(x, false).size] }
p pf("s", nil).include?(:upcase), pf("s", 0).include?(:then)
