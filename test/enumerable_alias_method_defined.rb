module Enumerable
  alias select2 select
  alias_method :map2, :map
  alias hid select
  private :hid
end
class Array; def own_only; end; end

[:select2, :map2, :hid, :nope2].each do |m|
  puts m.inspect
end
p Array.method_defined?(:select2)
p Array.method_defined?("map2")
p Array.public_method_defined?(:select2)
p Array.private_method_defined?(:select2)
p Array.method_defined?(:select2, false)
p Array.method_defined?(:hid)
p Array.method_defined?(:nope2)
p Hash.method_defined?(:select2)
p Hash.public_method_defined?(:map2)
p Range.method_defined?(:select2)
p Enumerator.method_defined?(:select2)
p Struct.method_defined?(:select2)
p Enumerable.method_defined?(:select2)
p String.method_defined?(:select2)
p Integer.method_defined?(:select2)
