# An extend under a run-time condition in a class's body: the class takes
# the module's methods when the statement runs, and not when it does not.
module M
  def m = :m
  def both = [:m, super]
end

module N
  def n = :n
end

module Hooked
  def self.extended(base)
    puts "extended #{base}"
  end
  def hooked = :hooked
end

class Parent
  def self.both = :parent
  def self.behind = :parent
end

# The statement runs
class A < Parent
  extend M if ARGV.empty?
  def self.own = m
end
p A.m, A.own, A.both, A.respond_to?(:m)

# It does not: nothing behind, and a parent's method behind
class B < Parent
  extend M if ARGV.size > 0
end
p((B.m rescue :none), B.both, B.respond_to?(:m))

# The block form, unless, and a module in each arm
class C
  if ARGV.empty?
    extend M
  else
    extend N
  end
end
p C.m, (C.n rescue :none)

class D
  unless ARGV.empty?
    extend M
  else
    extend N
  end
end
p((D.m rescue :none), D.n)

# A subclass, a case arm, two modules in one statement, and the hook
class E < A
end
p E.m, E.both

class F
  case ARGV.size
  when 0 then extend N
  when 1 then extend M
  end
end
p F.n, (F.m rescue :none)

class G
  extend M, N if ARGV.empty?
  extend N
end
p G.m, G.n

class H
  extend Hooked if ARGV.empty?
end
class I
  extend Hooked unless ARGV.empty?
end
p H.hooked, (I.hooked rescue :none)
