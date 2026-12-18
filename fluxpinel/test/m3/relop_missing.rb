# An operator the class does not define is a NoMethodError unless the class
# includes Comparable, which answers it from <=>.
def t(label)
  p [label, yield]
rescue NoMethodError => e
  p [label, e.class, e.name]
end

class Lt; def <(o) = true; end
class Gt; def >(o) = true; end
class Le; def <=(o) = true; end
class Ge; def >=(o) = true; end
class Cmp; def <=>(o) = 0; end
class Cmpable
  include Comparable
  def <=>(o) = 0
end

lt = Lt.new
t("lt <") { lt < 1 }
t("lt >") { lt > 1 }
t("lt <=") { lt <= 1 }
t("lt >=") { lt >= 1 }
t("gt <") { Gt.new < 1 }
t("gt >") { Gt.new > 1 }
t("le >") { Le.new > 1 }
t("ge <") { Ge.new < 1 }
t("cmp <") { Cmp.new < Cmp.new }
t("cmp >=") { Cmp.new >= Cmp.new }
t("cmp between?") { Cmp.new.between?(1, 2) }
t("cmp clamp") { Cmp.new.clamp(1, 2) }
t("cmp ==") { x = Cmp.new; x == x }
t("cmpable <") { Cmpable.new < Cmpable.new }
t("cmpable >") { Cmpable.new > Cmpable.new }
t("cmpable <=") { Cmpable.new <= Cmpable.new }
t("cmpable between?") { c = Cmpable.new; c.between?(c, c) }
t("cmpable clamp") { c = Cmpable.new; c.clamp(c, c).equal?(c) }
