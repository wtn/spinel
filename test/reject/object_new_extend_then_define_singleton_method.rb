# A define_singleton_method after an Object.new's extend: the extend is
# refused. (CRuby prints [:ds, :hi].)
module M
  def hi = :hi
end
o = Object.new
o.extend(M)
o.define_singleton_method(:hi) { [:ds, super()] }
p o.hi
