# Gem::Version.new of a string that is no version, of an empty one and of nil
def try
  p yield
rescue ArgumentError => e
  puts e.message
end

["abc!", "1..2", "-1", "1.", "1_0", "1.0\n2.0", "x y"].each { |s| try { Gem::Version.new(s).to_s } }
["", " ", " 1.2 ", "1.0\n", "1.0.rc-1"].each { |s| try { Gem::Version.new(s).to_s } }
try { Gem::Version.new([1]).to_s }
try { Gem::Version.new(:x).to_s }
try { Gem::Version.new(nil).segments }
try { Gem::Version.create("1,2").to_s }
p Gem::Version.correct?(""), Gem::Version.correct?("1.a"), Gem::Version.correct?("a.1")

v = Gem::Version.new("2.1")
p Gem::Version.create(v).equal?(v)
p v <=> "2.0", v <=> "junk!", v <=> nil, v <=> 2
try { v < "junk!" }
p Gem::Version.new("") == Gem::Version.new("0.0")
