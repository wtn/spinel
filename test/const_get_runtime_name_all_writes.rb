# const_get and const_defined? by a name known only at run time reach what the
# literal name reaches, whichever way the constant is written
module Pre
  FROM_PRE = :pre
  BOTH = :pre
end
module Top
  FROM_TOP = :top
end
include Top
class Object
  IN_OBJECT = :in_object
end
module Kernel
  IN_KERNEL = :in_kernel
end
Object::BY_PATH = :by_path
::BY_COLONS = :by_colons
TOP_OR ||= :top_or
TOP_A, TOP_B = :top_a, :top_b

module Outer
  class Box
    prepend Pre
    BOTH = :own
    OR_WRITTEN ||= :or
    LEFT, (MID, *REST) = :left, [:mid, :r1, :r2]
    def self.pick(n) = const_get(n)
  end
  Box::PATH_OR ||= :path_or
end
class Sub < Outer::Box; end

def show(k, n)
  puts "#{k}::#{n} #{k.const_get(n).inspect} #{k.const_defined?(n)}"
rescue NameError => e
  puts "#{e.class}: #{e.message} (#{e.receiver.inspect}, #{e.name.inspect})"
end

written = %w[OR_WRITTEN PATH_OR LEFT MID REST FROM_PRE BOTH]
above = %w[FROM_TOP IN_OBJECT IN_KERNEL BY_PATH BY_COLONS TOP_OR TOP_A TOP_B]
(written + above).each do |n|
  p [n, Outer::Box.const_get(n), Outer::Box.const_defined?(n), Outer::Box.const_defined?(n, false)]
  p [n, Sub.const_get(n), Sub.pick(n)]
end
above.each { |n| p [n, Object.const_get(n), Object.const_defined?(n)] }
[Outer::Box, Sub].each { |k| (written + above - ["BOTH"]).each { |n| show(k, n) } }

# a miss: the class asked is the error's receiver, the name is as given, or
# the Symbol where the program has one
def miss
  yield
rescue NameError => e
  puts "#{e.message} (#{e.receiver.inspect}, #{e.name.inspect})"
end
names = ["NoSuch", :OtherMiss, "lower"]
names.each do |n|
  miss { Outer::Box.const_get(n) }
  miss { Sub.pick(n) }
  miss { Object.const_get(n) }
  show(Sub, n)
end
miss { Outer::Box.const_get("Literal") }
miss { Outer::Box.const_get("Literal", false) }
miss { Outer::Box.const_get(:Sym) }
miss { Outer::Box.const_get("small") }

# a path is read from what the receiver's lookup reaches, a mixin's constants too
module Deep
  class Inner
    Z = 3
  end
end
module Mixes
  include Deep
end
def deep(n) = [Deep.const_get(n), Deep.const_defined?(n), Mixes.const_get(n), Mixes.const_defined?(n)]
p deep(["Inner::Z", "Inner"][ARGV.size])
p Deep::Inner.const_defined?(["Inner::Z", "Z"][ARGV.size])

# a wrong name given as a String is the Symbol where the program has it
WRONG = :zz
[["zz", "yy"], ["yy", "zz"]].each do |pair|
  begin
    Deep.const_get(pair[ARGV.size])
  rescue NameError => e
    p [e.message, e.name]
  end
end

# `NAME ||= v` writes where the outer NAME is nil or false, is set later or under a condition, or comes by a later mixin
def text(s) = s.reverse.reverse
NIL_TOP = nil
FALSE_TOP = false
CALL_TOP = Object.new.instance_variable_get(:@none)
COND_TOP = 1 if ARGV.size > 3
module LateMix; MIXED = 1; end
class Kept
  NIL_TOP ||= 3
  FALSE_TOP ||= 4
  CALL_TOP ||= 5
  COND_TOP ||= 6
  LATER_TOP ||= 7
  MIXED ||= 8
  include LateMix
end
LATER_TOP = 1
%w[NIL_TOP FALSE_TOP CALL_TOP COND_TOP LATER_TOP MIXED].each { |n| p [n, Kept.const_get(text(n)), Kept.const_defined?(text(n), false)] }
[Kept].each { |k| p k.const_get(text("NIL_TOP")), k.const_get("LATER_TOP") }

# ... and where a nearer NAME is nil, false or a call's value, though one farther out is not, or NAME is given again
NEAR = 1
GIVEN = 1
GIVEN = nil
CALLED = 1
BY_PATH = 1
BY_SET = 1
TWO = 1
MAYBE = 1
class NearParent
  NEAR = false
  const_set(:BY_SET, nil)
end
class NearKid < NearParent
  NEAR ||= 3
  BY_SET ||= 4
end
module MaybeMixed; MAYBE = nil; end
module NearOuter
  NEAR = nil
  CALLED = ENV["SPINEL_NO_SUCH_NAME"]
  TWO, OTHER = nil, 2
  class In
    include MaybeMixed if ARGV.empty?
    NEAR ||= 5
    GIVEN ||= 6
    CALLED ||= 7
    TWO ||= 8
    MAYBE ||= 9
  end
end
module PathOuter; end
PathOuter::BY_PATH = nil
module PathOuter
  class In
    BY_PATH ||= 10
  end
end
p NearKid.const_get(text("NEAR")), NearKid.const_get(text("BY_SET")), PathOuter::In.const_get(text("BY_PATH"))
%w[NEAR GIVEN CALLED TWO MAYBE].each { |n| p [n, NearOuter::In.const_get(text(n))] }
