# methods, public_methods and singleton_methods on an object of a
# BasicObject subclass that includes Kernel list what they list for an
# object of a class under Object.
module M
  def mod_m = 1
end
class E < BasicObject
  include ::Kernel
  include ::M
  def own = 1
  protected def prot = 2
  private def priv = 3
end
class G < E
  def gown = 4
end
class F
  def own = 1
end
e = E.new
g = G.new
p e.methods.include?(:own), e.methods.include?(:prot), e.methods.include?(:priv), e.methods.include?(:mod_m)
p e.public_methods.include?(:prot), e.public_methods.include?(:class), e.methods.include?(:instance_eval)
p e.methods.sort == (F.new.methods | [:prot, :mod_m]).sort
p e.public_methods(false).sort, e.methods(false), e.singleton_methods
p g.methods.include?(:gown), g.public_methods(false).sort, g.methods(false), g.singleton_methods
def g.sg = 5
p g.singleton_methods, g.methods(false), g.public_methods(false).sort, g.methods.include?(:sg)
[e, F.new, "str"].each { |x| p x.methods.include?(:own) }
f = g.methods(g.methods.size > 0).size > 10
p f, g.methods(!f)

# a blank slate without Kernel answers none of them
class B < BasicObject
end
b = B.new
begin
  b.methods
rescue NoMethodError
  puts "NoMethodError"
end
