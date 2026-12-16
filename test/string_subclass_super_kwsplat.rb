# A String subclass's super into each_line and lines with a `*` and a `**`
class Buf < String
  def each_line(*a, **kw, &b) = super(*a, **kw, &b)
  def lines(*a, **kw) = super(*a, **kw)
end

b = Buf.new("ab\ncd\n")
b.each_line("c") { |l| p l }
b.each_line(chomp: true) { |l| p l }
b.each_line { |l| p l }
p b.lines(chomp: true)
p b.lines("c")
begin
  b.each_line(nope: 1) { |l| p l }
rescue ArgumentError => e
  p e.message
end

# A Hash replacement through a bare super into gsub
class Buf2 < String
  def gsub(*a) = super
  def sub(*a, &b) = super
end

p Buf2.new("héllo").gsub(/l/, "l" => "1")
p Buf2.new("héllo").gsub("l", "1")
p Buf2.new("héllo").sub(/l/) { |m| m.upcase }
p Buf2.new("héllo").sub(/l/, "l" => "L")

# A splat that passes a boxed pattern and replacement to gsub and sub
[[".", "\\0\\0"], [/(b)/, "<\\1>"], ["b", {"b" => "B"}], [/l/, {"l" => "1"}]].each do |a|
  p "a.b".gsub(*a), "héllo".sub(*a)
end

# The same through `(...)`
class Buf3 < String
  def each_line(...) = super
  def gsub(...) = super
end

b3 = Buf3.new("ab\ncd\n")
b3.each_line("c") { |l| p l }
b3.each_line(chomp: true) { |l| p l }
p Buf3.new("héllo").gsub(/l/, "l" => "1")
p Buf3.new("héllo").gsub("l") { |m| m.upcase }
