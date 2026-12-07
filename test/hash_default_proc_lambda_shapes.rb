# Hash#default_proc answers the Proc given as the default, lambda? and
# equal? included: set with default_proc= on a Hash made by Hash.new, kept
# by merge, given to Hash.new as its block, and copied into a Hash
# subclass from Symbol-keyed and Integer-keyed sources in one program.

lam = ->(h, k) { k }

h1 = Hash.new
h1.default_proc = lam
p h1.default_proc.lambda?, h1.default_proc.equal?(lam), h1[:z]

a = {a: 1}
a.default_proc = lam
m = a.merge({b: 2})
p m.default_proc.lambda?, m[:q]
x = a.merge({1 => 2})
p x.default_proc.lambda?, x.default_proc.equal?(lam), x[:r]

h3 = Hash.new(&lam)
p h3.default_proc.lambda?, h3.default_proc.equal?(lam), h3[:w]

class Sub < Hash
  def copy_from(src) = (self.default_proc = src.default_proc; self)
end
s1 = {x: 1}
s1.default_proc = lam
s2 = {1 => 2}
s2.default_proc = lam
c1 = Sub.new.copy_from(s1)
c2 = Sub.new.copy_from(s2)
p c1.default_proc.lambda?, c1.default_proc.equal?(lam), c1[:m]
p c2.default_proc.lambda?, c2[3]

g = {a: 1}
g.default_proc = ->(hh, k) { hh[k] = 0 }
n = g.merge({1 => 2})
n[:z]
p n, g
