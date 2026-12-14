# A second extend on an Object.new is refused. (CRuby prints :b, 1.)
module A
  def hi = :a
  def a = 1
end
module B
  def hi = :b
end
o = Object.new
o.extend(A)
o.extend(B)
p o.hi, o.a
