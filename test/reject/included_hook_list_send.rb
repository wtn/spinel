# spinel: reject-unsupported: a mixin of a module a block parameter holds, inside a mixin hook
module D1; def d1 = 1; end
module Conc
  def self.included(b)
    [D1].each { |d| b.send(:include, d) }
  end
end
class C3; include Conc; end
p C3.ancestors.take(3)
