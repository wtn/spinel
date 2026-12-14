# extend on an Object.new of a module that prepends another module: the
# prepended module's method is not put ahead, so the extend is refused.
# (CRuby prints [:p, :hi].)
module P
  def hi = [:p, super]
end
module M
  prepend P
  def hi = :hi
end
o = Object.new
o.extend(M)
p o.hi
