# obj.methods(all) and public_methods(all) on a builtin value, with `all` a
# value the run decides: the class's whole list when it is truthy, and for
# methods the empty list (a builtin value has no singleton methods) when not.

def has_upcase(o, all) = o.methods(all).include?(:upcase)
def own(o, all) = o.methods(all)
def has_amp(o, all) = o.methods(all).include?(:&)
def pub(o, all) = o.public_methods(all).include?(:size)

class Pt
  def zz = 1
end

p has_upcase("bob", true), has_upcase("bob", false), has_upcase("bob", nil)
p own("bob", false), own(3, nil), own(:s, false), own(1.5, false)
p own([1], false), own({a: 1}, false), own(nil, false)
p own(Pt.new, false), own(Pt.new, true).include?(:zz)
p has_amp(true, 1), has_amp(false, :x), has_amp(true, false)
p pub("bob", true), pub([1], 1)
p [1].methods(false), 1.5.methods(false), "s".methods(false)

xs = ["bob", [1, 2], 7, Pt.new, nil]
xs.each { |x| p [own(x, false), has_upcase(x, true)] }
