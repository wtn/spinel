# define_method with Kernel's or Object's UnboundMethod of a builtin defines
# the builtin under the new name, as an alias does.
module Src
  def hi(x) = "hi #{x}"
end
module Probe
  define_method(:hello, Src.instance_method(:hi))
  define_method(:plain_respond_to?, Kernel.instance_method(:respond_to?))
  define_method(:plain_class, Kernel.instance_method(:class))
  define_method(:plain_frozen?, ::Kernel.instance_method(:frozen?))
  define_method(:plain_to_s, Object.instance_method(:to_s))
end
class Thing
  include Src
  include Probe
end
class Direct
  define_method(:plain_class, Kernel.instance_method(:class))
  define_method("plain_inspect", Kernel.instance_method(:inspect))
end
t = Thing.new
p t.hello(1), t.plain_class, t.plain_respond_to?(:to_s), t.plain_respond_to?(:zip), t.plain_frozen?, t.plain_to_s[0, 8]
d = Direct.new
p d.plain_class, d.plain_inspect[0, 9]
p Thing.new.respond_to?(:plain_class), Probe.instance_methods.sort
