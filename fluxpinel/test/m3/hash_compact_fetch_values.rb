# Hash#compact! and Hash#fetch_values
h = {"a" => nil, "b" => 1, "c" => nil, "d" => false}
p h.compact!
p h
p h.compact!
p({}.compact!)

d = Hash.new(5)
d["x"] = nil
d["y"] = 2
d.compact!
p d, d["zz"]

f = {"a" => nil}.freeze
begin
  f.compact!
rescue FrozenError => e
  p e.class
end
begin
  {"a" => 1}.freeze.compact!
rescue FrozenError => e
  p e.class
end

g = {"a" => 1, :b => 2, 3 => nil}
p g.fetch_values("a", :b, 3)
p g.fetch_values
p g.fetch_values("a", "a")
begin
  g.fetch_values("a", "zz")
rescue KeyError => e
  p e.class, e.message, e.key, e.receiver.equal?(g)
end
p g.fetch_values("a", "q", :w) { |k| k.to_s * 2 }
p({"a" => 1}.fetch_values("a"))

require "json"
t = JSON.parse('{"a":null,"b":1,"c":null}')
p t.compact!
p t
p t.compact!
begin
  {a: 1}.compact!(1)
rescue ArgumentError => e
  p e.message
end
begin
  JSON.parse('{"a":1}').freeze.compact!
rescue FrozenError => e
  p e.class
end
