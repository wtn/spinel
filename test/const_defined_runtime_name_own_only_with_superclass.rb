# a run-time name asked with const_defined?(name, false) of a class with a superclass answers from its own constants
class Base; INHERITED = 1; end
class Child < Base; VALUE = 42; end
[:VALUE, :Missing, :INHERITED].each do |n|
  p Child.const_defined?(n, false)
  p Child.const_defined?(n)
end
