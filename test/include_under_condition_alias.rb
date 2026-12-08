# An alias a module makes of one of its defs, where the module is included
# under a run-time condition: the class answers the alias when the include
# runs, and not when it does not.
module Dep
  def dep(x = 1) = [:dep, x]
  alias_method :dep2, :dep
  alias dep3 dep2
  def other = dep2(5)
end

def try = (yield rescue :none)

# The include runs, and does not
class A
  include Dep if ARGV.empty?
end
class B
  include Dep if ARGV.size > 0
end
a = A.new
b = B.new
p a.dep2, a.dep3(2), a.other, a.respond_to?(:dep2)
p try { b.dep2 }, try { b.dep3(2) }, b.respond_to?(:dep2)

# The class's own def of the aliased name: the alias is the module's
class C
  include Dep if ARGV.empty?
  def dep(x = 1) = [:own, x]
end
c = C.new
p c.dep2, c.dep, c.other

# A parent's method of the alias's name behind, in both arms
class Parent
  def dep2 = :parent
end
class D < Parent
  include Dep if ARGV.empty?
end
class E < Parent
  include Dep unless ARGV.empty?
end
p D.new.dep2, E.new.dep2, try { E.new.dep3 }

# A class that includes the module for sure is as before
class U
  include Dep
end
p U.new.dep2, U.new.dep3(4), U.new.other
