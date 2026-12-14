# An instance_exec on an Object.new after its extend may define a
# singleton method ahead of the module's: the extend is refused.
# (CRuby prints [:ix, :hi].)
module M
  def hi = :hi
end
o = Object.new
o.extend(M)
o.instance_exec { define_singleton_method(:hi) { [:ix, super()] } }
p o.hi
