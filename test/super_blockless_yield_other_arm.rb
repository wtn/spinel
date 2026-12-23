# `block_given? ? [name, yield] : name` reached by a `super` without a block answers the other arm.
class B
  class << self
    def me = block_given? ? [name, yield] : name
    def who = block_given? ? [self, yield] : self
    def ts = block_given? ? [to_s, yield] : "#{to_s}/#{superclass}"
    def iv = block_given? ? [@t, yield] : @t
  end
  @t = "B"
end
class I < B
  class << self
    def me = super
    def who = super
    def ts = super
    def iv = super
  end
  @t = "I"
end
p I.me
p I.who
p I.ts
p I.iv
p I.me { 1 }
p B.me, B.me { 2 }

class P
  def me(x) = block_given? ? yield(x) : [x]
end
class Q < P
  def me(x) = super
end
class R < Q
  def me(x) = super
end
p R.new.me(1)
p R.new.me(2) { _1 + 1 }
p Q.new.me(3)
