# `...` into a name that is an alias of an alias, with a def of the same name in another class: the alias's own chain gives the shape
class A; def original(x) = x; alias stage original; alias relay stage; end
class B; def stage(k: 0) = k; end
def invoke(...) = A.new.relay(...)
p invoke(7)
class A2; def original(x) = x; alias_method :stage, :original; alias_method :relay, :stage; end
class B2; def stage(k: 0) = k; end
def invoke2(...) = A2.new.relay(...)
p invoke2(8)
p B.new.stage(k: 3)
