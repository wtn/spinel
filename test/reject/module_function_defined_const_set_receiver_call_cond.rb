# `Object.const_set(:ZZ, SU)` writes a constant that is the module: a `defined?` on it asks the module's own method
module SU
  if defined?(ZZ.m)
    def m(a) = [:new, a]
  else
    def m(a) = [:old, a]
  end
  module_function :m
end
Object.const_set(:ZZ, SU)
p SU.m(5)
