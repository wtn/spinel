# A module included into a module under a run-time condition reaches the
# classes that include that module when the statement runs, and not when
# it does not.
module Dep
  def dep = [:dep, (super rescue :nosuper)]
  def only = :only
end

module Alt
  def alt = :alt
end

module Runs
  include Dep if ARGV.empty?
  def runs = :runs
end

module Skips
  include Dep if ARGV.size > 0
  def skips = :skips
end

class Parent
  def dep = :parent
end

# Nothing behind, and a parent's method behind
class A
  include Runs
end
class B
  include Skips
end
class C < Parent
  include Runs
end
class D < Parent
  include Skips
end
p A.new.dep, A.new.runs, (B.new.dep rescue :none), B.new.skips
p C.new.dep, D.new.dep
p A.include?(Dep), B.include?(Dep), A.new.is_a?(Dep), A.ancestors.take(3)

# The class's own method, written after and before the include
class E
  include Runs
  def dep = [:own, (super rescue :nosuper)]
end
class F
  def dep = [:own, (super rescue :nosuper)]
  include Skips
end
p E.new.dep, F.new.dep, E.new.only, (F.new.only rescue :none)

# The module's own method plus the conditional include
module OverRuns
  include Dep if ARGV.empty?
  def dep = [:over, (super rescue :nosuper)]
end
module OverSkips
  include Dep unless ARGV.empty?
  def dep = [:over, (super rescue :nosuper)]
end
class G
  include OverRuns
end
class H
  include OverSkips
end
p G.new.dep, H.new.dep

# A subclass, a module in each arm, and a module two levels up
class I < A
  def dep = [:kid, (super rescue :nosuper)]
end
p I.new.dep

module Either
  if ARGV.empty?
    include Dep
  else
    include Alt
  end
end
class J
  include Either
end
p J.new.only, (J.new.alt rescue :none)

module Top
  include Runs
end
module Topper
  include Top
  def topper = :topper
end
class K
  include Topper
end
p K.new.dep, K.new.topper

# The module opened again after a class included it
module Reopened
  def reopened = :reopened
end
class L
  include Reopened
end
module Reopened
  include Dep if ARGV.empty?
end
class M
  include Reopened
end
p L.new.only, M.new.only

# The module is among the class's own includes too
class N
  include Dep
  include Skips
end
class O
  include Skips
  include Dep
end
p N.new.only, O.new.only
