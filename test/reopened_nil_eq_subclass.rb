# A value that is nil or an instance of an Array or Hash subclass asks the ==
# the program gives NilClass, and so does === on a value that may be nil.
class NilClass
  def ==(other) = other.to_s == "none"
end
class List < Array; end
class Table < Hash; end
class Same < Array
  def ==(other) = other == :same
end
class Plain; end
Pair = Struct.new(:a)

def list(flag) = flag ? List.new : nil
def table(flag) = flag ? Table.new : nil
def same(flag) = flag ? Same.new : nil
def plain(flag) = flag ? Plain.new : nil
def pair(flag) = flag ? Pair.new(1) : nil
def word(flag) = flag ? "q" : nil
def number(flag) = flag ? 4 : nil

[false, true].each do |flag|
  l = list(flag)
  t = table(flag)
  s = same(flag)
  p [l == "none", l != "none", l == :none, l == nil, l == [], l === "none"]
  p [t == "none", t != "none", t == {}, t === :none]
  p [s == "none", s == :same, s != :same, s === "none"]
  p [plain(flag) === "none", pair(flag) === "none", pair(flag) === Pair.new(1)]
  p [word(flag) === "none", word(flag) === "q", number(flag) === "none", number(flag) === 4]
  puts(l == "none" ? "empty" : "list")
end
