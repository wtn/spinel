# a runtime const_get / const_defined? on a class with a superclass: a constant written with ||= is found, and a path relative to the
# class (`Inner::Deep` of `C::Inner::Deep`) is read from the class
class C < Object
  module Inner; class Deep; end; end
end
n = ["Inner::Deep", "zz"].first
p C.const_defined?(n)
p C.const_get(n)

class Base; end
class Child < Base; VALUE ||= 42; end
m = ["VALUE", "x"].first
p Child.const_get(m)
p Child.const_defined?(m)
