# extend on an Object.new of a module that includes another module: the
# included module's methods are not carried onto the object, so the extend
# is refused. (CRuby prints :hi, :n.)
module N
  def n = :n
end
module M
  include N
  def hi = :hi
end
o = Object.new
o.extend(M)
p o.hi, o.n
