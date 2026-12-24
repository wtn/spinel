# const_defined? and const_get by a name known only at run time: paths, wrong
# names, a computed inherit argument, and what `||=` does not write
def t = yield
Top = 5
module Box; X = 1; module In; Z = 3; end; end
["X", "::X", "::Box", "::Box::X", "::Top", "Top", "Box::X", "In::Z", "::In::Z", "A 1", "A::", "X::", "a::B",
 "In::a", "Nope::a", "In::Q", "::", ":", "", ":X", "In:Z", "In::Z::", "In::::Z", "::a", "::Nope", "String",
 "In::String", "In::Top", "X?"].each do |n|
  a = [true, false].map { |f| t { Box.const_defined?(n, f) } rescue [$!.message, $!.name] }
  puts "#{n.inspect} #{a.uniq.inspect}"
end
%i[X In::Z ::X a].each { |n| p [n, (Box.const_defined?(n) rescue $!.message), (Box.const_get(n) rescue $!.message)] }

module Inc; I = 7; end
class Uses; include Inc; O = 8; end
class Blank < BasicObject; Q = 1; end
[true, false, nil].each do |f|
  %w[I O Uses String Box::X].each { |n| p [f, n, Uses.const_defined?(n, f), Box.const_defined?(n, f), Object.const_defined?(n, f)] }
end
p %w[Q String BasicObject ::String ::Q].map { |n| Blank.const_defined?(n) }

# const_get(name, false) on self reads what self's own class holds
class Top0; W = 0; def self.g(n) = const_get(n, false); def self.h(n, f) = const_get(n, f); end
class Mid < Top0; V = 1; end
class Low < Mid; W = 2; end
[Top0, Mid, Low].each do |k|
  %w[W V U].each { |n| p [k, n, (t { k.g(n) } rescue $!.message), (t { k.h(n, true) } rescue $!.message)] }
end

# a constant with ||= is written only where the lookup finds none
class Own; Y ||= 2; def self.g(n) = const_get(n, false); end
class Kid < Own; end
p (Kid.g(["Y", "X"][ARGV.size]) rescue :none), Own.g(["Y", "X"][ARGV.size])
A1 = :top
module Pre; A1 = :pre; end
class Pred; prepend Pre; A1 ||= 1; end
class Plain; A1 ||= 1; end
p Pred.const_get(["A1", "X"][ARGV.size]), Plain.const_get(["A1", "X"][ARGV.size])
p Pred.const_defined?(["A1", "X"][ARGV.size], false), Plain.const_defined?(["A1", "X"][ARGV.size], false)
