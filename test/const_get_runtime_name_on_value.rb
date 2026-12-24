# const_get and const_defined? by a run-time name on a class held in a value
module Pre; LIMIT = :pre; end
class Box; LIMIT = 1; LEFT, RIGHT = 1, 2; end
class Kid < Box; end
class Late; LIMIT ||= 5; prepend Pre; end
module Mod; LIMIT = 50; include Pre; end
TOPX = 9
def t
  yield
rescue NameError, TypeError => e
  [e.class, e.message]
end
def name(s) = s.reverse.reverse

[[Mod, 1], [Box, 3], [Kid, 3], [Late, 3], [Object, 3]].each do |pair|
  k = pair[ARGV.size]
  %w[LIMIT LEFT TOPX].each do |n|
    p [k, n, t { k.const_get(name(n)) }, t { k.const_get(name(n), false) }, k.const_defined?(name(n))]
  end
  flag = ARGV.empty?
  p t { k.const_get(name("LIMIT"), flag) }, t { k.const_get(name("TOPX"), !flag) }
  p %w[Box::LIMIT Late::LIMIT Math::PI Errno::ENOENT Math::QQ ::Box].map { |n| k.const_defined?(n) }
end
[Box, Kid].each { |k| ["LIMIT"].each { |n| p k.const_get(n) } }

# a class or module other than Object finds no name of Object's without its ancestors
p t { Mod.const_get(name("TOPX"), nil) }, t { Kernel.const_get(name("TOPX"), false) }

# the name can be a String, a Symbol or an object with to_str
class Named; def initialize(s) = @s = s; def to_str = @s; end
[nil, 5, ["LIMIT"], "LIMIT", :LIMIT, Named.new("LIMIT")].each { |n| p [t { Box.const_get(n) }, t { Box.const_defined?(n) }] }

# NameError#name is the Symbol of a constant the program has, and a String's part outlives its String
begin; Object.const_get("LIMIT"); rescue NameError => e; p e.message, e.name; end
begin; Object.const_get(name("LEFT")); rescue NameError => e; p e.message, e.name; end
begin; Box.const_defined?(["q z", "B"].join("::")); rescue NameError => e; p e.message, e.name; end
begin; Box.const_get(["q z", "B"].join("::")); rescue NameError => e; p e.message, e.name; end

# ||= writes none where the top level has the name through ||= too
TOPC ||= :top
class Own; TOPC ||= :mine; end
p Own.const_get(name("TOPC")), Own.const_defined?(name("TOPC"), false)

# a path on a value begins at its class's own nested names, then Object's; a class below BasicObject has none of those
module In; Q = 9; Z = 8; end
module Deep; module In; Z = 3; end; class K; class D; W = 1; end; end; end
class Par; include Deep; end
class Bare < BasicObject; T = 2; end
[[Deep, 1], [Par, 1], [In, 1], [Object, 1], [Bare, 1]].each do |pair|
  k = pair[ARGV.size]
  p k, %w[In::Q In::Z K::D::W K::D In K::Nope Bare::T T].map { |x| [k.const_defined?(name(x)), (k.const_get(name(x)) rescue :none)] }
end
