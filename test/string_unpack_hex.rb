# unpack1("H*") and unpack("H*") written as literals have their own runtime
# function: the values, encodings and errors are those of the other formats
s = "ab\xff\x00".b
h = s.unpack1("H*")
p h, h.encoding, h.frozen?, "".unpack1("H*"), "".unpack1("H*").encoding, "é".unpack("H*"), "é".unpack("H*")[0].encoding
p s.unpack1("H*", offset: 1), s.unpack1("H*", offset: 4)
h << "é"
p h, h.encoding
begin; s.unpack1("H*", offset: 5); rescue ArgumentError => e; p e.message; end
begin; s.unpack1("H*", offset: -1); rescue ArgumentError => e; p e.message; end
x = [nil, "a"][0]
begin; x.unpack1("H*"); rescue NoMethodError => e; p e.message.sub(/ for .*/, ""); end
p [1, "a"].last.unpack1("H*")
class S < String; end
p S.new("hi").unpack1("H*")
class W; def unpack1(f) = "w#{f}"; end
[W.new, "a"].each { p _1.unpack1("H*") }
big = "x" * 100000
p big.unpack1("H*").size
p s.unpack("H*", offset: 1), s.unpack("H*")[0].encoding
def poly(v) = v.unpack1("H*")
def polya(v) = v.unpack("H*")
p poly("z"), poly([1, "yz"].last), polya("q"), [1, "r"].last.unpack1("H*", offset: 0)
def polyo(v) = v.unpack1("H*", offset: 1)
p polyo("abc"), polyo([1, "de"].last), "abc".unpack("H*" "").size
begin; poly(3); rescue NoMethodError => e; p e.message; end
x = "ab".unpack1("H*"); x << "zz"; x.upcase!; p x, x.encoding
p "ab".unpack1("H*").frozen?, "ab"&.unpack1("H*"), [nil, "q"][0]&.unpack1("H*")
y = [nil, "q"][1]; p y&.unpack1("H*"), "ab".send(:unpack1, "H*"), "ab".public_send(:unpack1, "H*", offset: 1)
p %w[a b].map { _1.unpack1("H*") }, %w[a b].map(&->(z) { z.unpack1("H*") }), {a: "c".unpack1("H*")}
a1, b1 = "hi".unpack("H*"); p a1, b1
def m(s) = s.unpack1("H*").to_i(16) + 1
p m("a"), m("b".b), "abcdefgh".unpack1("H*")[0, 4], "#{"z".unpack1("H*")}!"
def n(s) = return(s.unpack1("H*"))
p n("a"), n("b").then { _1 + "0" }
class T; def initialize = @h = nil; def go(s) = (@h ||= s.unpack1("H*")); end
t = T.new; p t.go("k"), t.go("l")
# a splice of a high character leaves the US-ASCII answer UTF-8
[->(h) { h[1] = "é" }, ->(h) { h[1, 2] = "é" }, ->(h) { h[1..2] = "é" },
 ->(h) { h[/1/] = "é" }, ->(h) { h["1"] = "é" }, ->(h) { h.insert(1, "é") },
 ->(h) { h.bytesplice(0, 2, "é") }].each do |edit|
  ["abc".unpack1("H*"), "abc".unpack("H*")[0], "abc".unpack1("H4"),
   "616263".dup.force_encoding("US-ASCII")].each do |h|
    edit.(h)
    p h, h.encoding, h.encode("UTF-8").size
  end
end
