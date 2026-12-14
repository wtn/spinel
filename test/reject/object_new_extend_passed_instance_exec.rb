# A method may get the extended Object.new as its argument: the extend is
# refused. (CRuby prints [:rm, :hi].)
module M
  def hi = :hi
end
def run(y) = y.instance_exec { singleton_class.send(:define_method, :hi) { [:rm, super()] } }
o = Object.new
o.extend(M)
run(o)
p o.hi
