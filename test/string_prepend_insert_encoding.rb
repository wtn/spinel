# String#prepend and #insert leave the receiver in the encoding of the result:
# a binary argument with a high byte makes an ASCII receiver binary, and a
# UTF-8 argument makes an ASCII-only binary receiver UTF-8
def sh(s) = p([s.encoding.to_s, s.bytes, s.valid_encoding?])
def id(x) = x + ""

class Box
  attr_accessor :s
  def initialize(s) = @s = s
end

hi = 233.chr
s = +"ab"
s.prepend(hi)
sh s
s << "c"
sh s

s = "ab".encode("US-ASCII")
t = s.prepend(hi, "z")
sh s
sh t

s = "ab".b
other = s
s.prepend("é")
sh other

s = "".b
s.prepend(id("é"), id("z"))
sh s

s = [+"ab", 1].first
s.prepend(hi)
sh s
s = ["ab".b, 1].first
s.insert(1, "é")
sh s
s = [+"ab", 1].first
sh s.insert(-1, hi)

s = +"ab"
s.insert(1, hi)
sh s

b = Box.new(+"ab")
b.s.prepend(hi)
sh b.s
h = { a: "ab".b, b: 1 }
h[:a].prepend("é")
sh h[:a]
s = +"ab"
s.upcase!.prepend(hi)
sh s

# an ASCII argument leaves the receiver's encoding
s = "ab".b
s.prepend("c")
sh s
s = "ab".encode("US-ASCII")
s.prepend("c".b)
sh s
s = [+"é", 1].first
s.insert(0, "c".b)
sh s

begin
  (+"é").prepend(hi)
rescue Encoding::CompatibilityError => e
  puts e.message
end
