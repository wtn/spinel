# A respond_to? probe of an alias a reopened Enumerable makes of a method
# the same body does not define: an Array, a Hash, a Range, an Enumerator
# and a class that includes Enumerable answer true, with or without
# include_all; a private alias, a name a module the receivers do not
# include aliases, and a receiver without Enumerable, answer false.
module Enumerable
  alias select2 select
  alias hid select
  private :hid
end

module M
  def s1 = 1
  alias s2 s1
end

class Box
  include Enumerable
  def each = yield(1)
end

p [1].respond_to?(:select2)
p({a: 1}.respond_to?(:select2))
p (1..2).respond_to?(:select2)
p [1].each.respond_to?(:select2)
p [1].respond_to?(:select2, true)
p Box.new.respond_to?(:select2)
p [1].respond_to?(:s2)
p [1].respond_to?(:hid)
p 5.respond_to?(:select2)
p Enumerable.method_defined?(:select2)
p Array.instance_methods.include?(:select2)
