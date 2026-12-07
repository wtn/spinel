# An alias of an Object or Kernel method written in a module is the
# builtin's method on an object of a class that includes the module.
module Probe
  alias_method :plain_respond_to?, :respond_to?
  alias_method :plain_class, :class
  alias plain_to_s to_s
  alias_method :plain_frozen?, :frozen?
  alias_method :plain_inspect, :inspect
  alias_method :same?, :equal?
  alias_method :plain_hash, :hash
end
class Thing
  include Probe
end
class Kid < Thing; end
t = Thing.new
p t.plain_class, t.plain_respond_to?(:to_s), t.plain_respond_to?(:nope), t.plain_to_s[0, 8], t.plain_frozen?
p t.plain_inspect[0, 8], t.same?(t), t.same?(Thing.new), t.plain_hash == t.hash
k = Kid.new
p k.plain_class, k.plain_to_s[0, 6], k.plain_respond_to?(:plain_class)
p Thing.instance_methods(false).sort, Probe.instance_methods.sort

# through a module that includes the module
module Inner
  alias_method :inner_class, :class
end
module Outer
  include Inner
end
class Nested; include Outer; end
p Nested.new.inner_class

# an alias of class in a class
class Direct
  alias_method :plain_class, :class
  alias real_class class
end
class DirectKid < Direct; end
p Direct.new.plain_class, DirectKid.new.real_class
