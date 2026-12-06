# Class.new(base) with base a local holding a constant class: the superclass is that class.
class Base; end
base = Base
Derived = Class.new(base) {}
p Derived.superclass == Base
