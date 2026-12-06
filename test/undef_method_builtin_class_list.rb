# undef_method of an Object method over a literal list of builtin classes, called on typed receivers.
class Object
  def with(**) = :with
end
[NilClass, TrueClass, FalseClass, Integer, Float, Symbol].each do |klass|
  klass.undef_method(:with)
end
class K; end
def show
  yield
rescue NoMethodError => e
  e.message
end
t = true; f = false; i = 1; fl = 1.5; sy = :a; s = "s"; k = K.new
p show { nil.with }, show { t.with }, show { (1 == 1).with }, show { nil&.with }, show { f.with }, show { i.with }, show { fl.with }, show { sy.with }
p show { s.with }, show { k.with }
p i.respond_to?(:with), nil.respond_to?(:with), t.respond_to?(:with), f.respond_to?(:with), fl.respond_to?(:with), sy.respond_to?(:with), s.respond_to?(:with)
p show { i.send(:with) }, show { s.send(:with) }
