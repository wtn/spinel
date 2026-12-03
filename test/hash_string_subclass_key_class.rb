# A String subclass instance as a Hash key: the Hash stores a frozen copy
# of the key's own class, as rb_str_new_frozen makes it, and a frozen key as
# it is. to_s of a boxed String subclass instance is a new String.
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
