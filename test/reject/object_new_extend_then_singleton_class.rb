# A `class << o` after an Object.new's extend: the extend is refused.
# (CRuby prints [:sc, :hi].)
module M
  def hi = :hi
end
o = Object.new
o.extend(M)
class << o
  def hi = [:sc, super]
end
p o.hi
