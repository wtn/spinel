# spinel: reject-unsupported: (CallNode `build`)
# The same through a class-body macro on a reopened Module, over its rest
# parameter: the later write of the block local is refused, where binding the
# earlier value would answer :before (CRuby: :after).
class Module
  def build(*ns)
    ns.each do |n|
      m = :before
      define_method(n) { m }
      m = :after
    end
  end
end
class K
  build :a
end
p K.new.a
