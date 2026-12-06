# Child.const_get(:X) before the `class X` of the module it includes has run reads Base::X, after it M::X
module M; end
class Object
  def helper = 0
end
class Base
  class X; end
end
class Child < Base
  include M
end

p Child.const_get(:X)
module M
  class X; end
end
p Child.const_get(:X)
