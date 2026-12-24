# A module's method taken by instance_method binds an object of a class that does
# not include the module, and a value of a builtin class: self, its instance
# variables and its calls are the bound object's.
module Mm
  K = 4
  def cc(a, b = K, *r, k: 1, &q) = [self, a, b]
  def two = [:two, @v, __method__]
  def yi = [yield(self), 1]
  def cp = instance_variables
  def chain = other + 1
  def other = 5
  def set(x) = (@v = x)
end
class D
  include Mm
  def other = 8
  def initialize = @v = 3
end
class Q; def other = 20; def initialize = @v = 6; end
m = Mm.instance_method(:cc)
p m.name, m.original_name, m.owner, m.inspect[/Mm#\w+/], m.to_s[/#\w+\(/]
b = m.bind(5)
p b.name, b.original_name, b.owner, b.receiver, b.unbind.name, b.inspect[/Mm#\w+/]
h = { m => 1 }
p h[Mm.instance_method(:cc)], [m, m].uniq.size
t = Mm.instance_method(:two)
p t.bind(D.new).call, t.bind(Q.new).call, t.bind_call(Q.new), t.bind("s").call
p Mm.instance_method(:yi).bind(3).call { |x| x + 1 }, Mm.instance_method(:chain).bind(Q.new).call, Mm.instance_method(:chain).bind(D.new).call
q = Q.new
Mm.instance_method(:set).bind(q).call(11)
p t.bind(q).call, Mm.instance_method(:cp).bind(q).call
[1, "a", :b, nil, D.new, Q.new].each { |v| r = m.bind(v).call(1); p r[0].class }
begin
  Mm.instance_method(:chain).bind(5).call
rescue NameError => e
  puts e.message
end
p 5.respond_to?(:cc), Object.instance_methods(false), Object.method_defined?(:cc), D.new.method(:two).owner, D.instance_method(:two).bind(D.new).call
begin
  5.cc(1)
rescue NameError => e
  puts e.message
end
begin
  Mm.instance_method(:set).bind(5).call(1)
rescue => e
  p e.class
end

# A constant of the module, of the one around it, and a module opened twice
module Outer
  UNIT = "u"
  module Inner
    SIZE = 2
    private def hidden = [self, SIZE]
    def show(a = SIZE) = "#{self}#{UNIT}#{a}"
  end
  module Inner
    def more = to_s * SIZE
  end
end
i = Outer::Inner.instance_method(:show)
p i.bind("s").call, i.bind(7).call(3), i.bind_call(:a), Outer::Inner.instance_method(:more).bind(4).call
p Outer::Inner.instance_method(:hidden).bind(6).call, 6.methods.grep(/twin/), 6.private_methods.grep(/twin/)

# Comparable, which a builtin class has too
module Comparable
  def tag = [self, to_s, is_a?(Integer)]
  def helper = "h"
  def ask = helper
end
c = Comparable.instance_method(:tag)
p c.bind(5).call, c.bind("s").call, c.bind(:b).call, c.name, c.owner
p Comparable.instance_method(:ask).bind(5).call, 5.ask, 5.tag
