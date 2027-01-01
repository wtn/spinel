# An empty Array literal as the receiver of an operation with another Array or an object with a to_ary
class Pair
  def to_ary = [6, "t"]
end
class Ints
  def to_ary = [6, 7]
end
def same(a) = a
def joined(a = [].concat([1, 2])) = a
def replaced(a: [].replace(["s"])) = a
def sized(a = [].concat([1.5]).concat([2])) = a.size

pair = Pair.new
p [] + pair, [] + Ints.new
p [] - pair, [] | pair, [] & pair
p [] <=> pair
p [].union(pair), [].union(pair, [9]), [].difference(pair), [].intersection(pair, [6])
p ([] + pair).size
e = []
p e + pair, e | Ints.new
p [].concat(pair), [].replace(Ints.new)
begin
  [] + Object.new
rescue TypeError => err
  puts err.message
end

p same([].concat([1, 2])), same([].replace([1.5])), same([] + [1, 2])
p joined, joined(["z"])
p replaced, replaced(a: [3])
p sized
b = [].concat([1, 2])
b << "x"
p b
