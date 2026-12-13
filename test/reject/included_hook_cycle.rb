# spinel: reject-unsupported: a mixin hook that mixes its module into a class it defines again, which may not end
module A
  def self.included(base) = base.include(B)
end
module B
  def self.included(base) = base.include(A)
end
class K; include A; end
p :ok
