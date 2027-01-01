# Gem::Version refuses a malformed version string, takes an empty one and nil
# as "0", and is comparable with a well-formed String only.
def show(v)
  version = Gem::Version.new(v)
  p [v, version.to_s, version.segments, version]
rescue ArgumentError => e
  p [v, e.message]
end

[nil, "", " ", "1.2 ", " 1", "1-a", "1.a-b.c", 5, 1.5, "1\n", "01.2"].each { |v| show(v) }
["abc!", "1..2", "junk", "1.", ".1", "1\n2", "1_0", "1.2.b!", "x y", :x, [1]].each { |v| show(v) }

p [nil, "", "1.2", 3, "junk", "1..2", :x].map { |v| Gem::Version.correct?(v) }

one = Gem::Version.new("1")
p Gem::Version.create(one).equal?(one)
p Gem::Version.create("2.0"), Gem::Version.create(nil)
begin
  Gem::Version.create("x y")
rescue ArgumentError => e
  p e.message
end

p one <=> "junk", one <=> nil, one <=> 1, one <=> :x, one <=> "1.0", one <=> "2"
p one == "1", one == nil, Gem::Version.new("0") == nil, one == 1
begin
  one < "junk"
rescue ArgumentError => e
  p e.message
end
p Gem::Version.new("1.10") > "1.9"
