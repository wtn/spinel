# A library that require loads calls the hooks, and a refinement calls those of Module.
class Module
  def const_added(name) = (puts "const #{name}" if self == Object)
end
require "forwardable"
require "tsort"
p Set.new([1]).size

class Class
  def method_added(name) = puts("Class #{name}")
end
class Refined
  def self.method_added(name) = puts("own #{name}")
  def a = 1
end
module Refining
  refine(Refined) do
    def b = 2
    alias c b
  end
end
class Module
  def method_added(name) = puts("Module #{name}")
end
module Refining
  refine(Refined) { def d = 3 }
end
