# spinel: reject-unsupported: Module#define_method with a non-literal name
# A define_method in a class method's loop whose block reads a block local
# the iteration writes again afterwards: the method closes over the local and
# CRuby's `a` returns :after. The compile-time loop would bind the value the
# local held when the method was made, so the loop is refused.
class K
  def self.build
    [:a].each do |n|
      m = :before
      define_method(n) { m }
      m = :after
    end
  end
  build
end
p K.new.a
