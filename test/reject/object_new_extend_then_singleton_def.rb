# A def on an Object.new after its extend is ahead of the module's method;
# the extend is refused. (CRuby prints :own.)
module M
  def hi = :hi
end
o = Object.new
o.extend(M)
def o.hi = :own
p o.hi
