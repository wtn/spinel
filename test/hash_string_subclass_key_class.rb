# A String subclass instance as a Hash key: the Hash stores the instance
# as it is, of its own class and unfrozen, as CRuby 4.0 does, and a String
# key as a frozen copy. to_s and to_str of a String subclass instance are a
# new String.
class SK < String; end
h = { SK.new("a") => 1, "b" => 2 }
h.each_key { |k| p [k, k.class, k.instance_of?(String), k.frozen?] }
h.each { |k, v| p k.instance_of?(String) }
p h.keys.map(&:class)
src = SK.new("m")
g = {}
g[src] = 1
p [g.keys[0].class, g.keys[0].frozen?, src.frozen?, g.keys[0].equal?(src)]
fz = SK.new("f").freeze
g[fz] = 2
p [g.keys[1].class, g.keys[1].equal?(fz)]
p g[SK.new("m")], g["m"], g["f"]
o = { SK.new("x") => 1, 5 => 2 }
o.each_key { |k| ks = k.to_s; p [ks.instance_of?(String), ks.class] }
s = [SK.new("y"), 5][ARGV.size]
p s.to_s.class, s.class
# to_str of a String subclass instance is a new String too, typed or boxed
x = SK.new("t")
p x.to_str.class
z = [SK.new("t"), 1][ARGV.size]
w = ["plain", 1][ARGV.size]
p z.to_str.class, z.to_str, w.to_str.class, w.to_str
