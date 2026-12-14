# extend on an Object.new that has a singleton method already: the
# module's method would run ahead of the object's own, so the extend is
# refused. (CRuby prints :own.)
module M
  def hi = [:m, super]
end
o = Object.new
def o.hi = :own
o.extend(M)
p o.hi
