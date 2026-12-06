# Class.new(base) with base a local holding a constant class: the superclass is that class.
class Base; end
base = Base
derived = Class.new(base) {}
p derived.superclass == Base
