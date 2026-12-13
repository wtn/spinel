# spinel: reject-unsupported: a mixin of a module a block parameter holds, inside a mixin hook
module D1; def d1 = 1; end
module D2; def d2 = 2; end
DEPS = [D1, D2]
module Feature
  def self.included(b)
    DEPS.each { |d| b.include(d) }
  end
end
class K; include Feature; end
p K.ancestors.take(4), K.new.d1, K.new.d2
