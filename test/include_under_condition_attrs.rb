# The attr forms of a module included under a run-time condition: the
# class has the accessors when the include runs, and not when it does not.
module Inner
  attr_accessor :inner
end

module Dep
  include Inner
  attr_accessor :tag
  attr_reader :ro
  attr_writer :wo
  def dep = [:dep, @tag, @wo]
  def set_ro = @ro = :ro
end

def try = (yield rescue :none)

# The include runs
class A
  include Dep if ARGV.empty?
end
a = A.new
p a.respond_to?(:tag=), a.respond_to?(:tag), a.respond_to?(:ro), a.respond_to?(:wo=), a.respond_to?(:inner=)
a.tag = 3
a.wo = 4
a.inner = 5
a.set_ro
p a.tag, a.ro, a.inner, a.dep

# It does not
class B
  include Dep if ARGV.size > 0
end
b = B.new
p b.respond_to?(:tag=), b.respond_to?(:tag), b.respond_to?(:inner)
p try { b.tag = 1 }, try { b.tag }, try { b.ro }, try { b.inner }

# A parent's accessor behind, in both arms
class Parent
  attr_accessor :tag
  def initialize = @tag = :parent
end
class C < Parent
  include Dep if ARGV.empty?
end
class D < Parent
  include Dep unless ARGV.empty?
end
c = C.new
d = D.new
c.tag = :c
d.tag = :d
p c.tag, d.tag, c.respond_to?(:inner), d.respond_to?(:inner)

# The class's own accessor and its own def of the name, in both arms
class E
  include Dep if ARGV.empty?
  attr_reader :tag
  def initialize = @tag = :own
end
class F
  include Dep if ARGV.size > 0
  attr_reader :tag
  def initialize = @tag = :own
end
e = E.new
f = F.new
p e.tag, try { e.tag = 1 }, e.tag, f.tag, try { f.tag = 1 }, f.tag

class G
  def tag = [:def, (super rescue :nosuper)]
  include Dep if ARGV.empty?
end
class H
  def tag = [:def, (super rescue :nosuper)]
  include Dep if ARGV.size > 0
end
g = G.new
h = H.new
p g.tag, try { g.tag = 9 }, g.tag, h.tag, try { h.tag = 9 }

# The module included for sure by another class is as before
class U
  include Dep
end
u = U.new
u.tag = 7
p u.tag, u.dep
