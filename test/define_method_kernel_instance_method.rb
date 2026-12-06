# define_method with an UnboundMethod of Kernel or Object defines a method
# that runs the builtin on the receiver.
module Probe
  define_method(:plain_respond_to?, Kernel.instance_method(:respond_to?))
  define_method(:plain_class, Object.instance_method(:class))
end

class Thing
  include Probe
end

class Other
  define_method(:kind, Kernel.instance_method(:class))
  define_method(:frozen_now?, Kernel.instance_method(:frozen?))
end

t = Thing.new
p t.plain_respond_to?(:to_s)
p t.plain_respond_to?(:nope)
p t.plain_class
o = Other.new
p o.kind
p o.frozen_now?
p o.freeze.frozen_now?

class P
  def to_s = "P!"
end
class A < P
  define_method(:ks, Kernel.instance_method(:class))
end
p A.new.ks
