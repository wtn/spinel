# a method_missing a module or a class object has: a boxed `value` it answers does not raise past it
module Comparable
  def method_missing(n, *a) = n == :value ? nil : super
end
class Foo
  def self.method_missing(n, *a) = n == :value ? nil : super
end
def pick(a, i) = a[i]
all = [Thread.new { 1 }, 2, "s", Foo]
all.size.times { |i| p pick(all, i).value }
