# Another variable may be the extended Object.new: the extend is refused.
# (CRuby prints [:ix, :hi].)
module M
  def hi = :hi
end
o = Object.new
x = o
o.extend(M)
x.instance_exec { define_singleton_method(:hi) { [:ix, super()] } }
p o.hi
