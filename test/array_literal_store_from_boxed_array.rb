# insert, concat and replace on an Array literal take elements of another kind
def ints = [[1, 2], ["b"]][0]
def mixed = [[1, "x"], 3][0]
def floats = [[1.5], 3][0]
I = [8, 9]
F = [2.5]
S = ["s"]

p [0.5].insert(0, *ints)
p [0.5].insert(1, 7, *mixed)
p [3].insert(-1, *floats)
p [3].insert(*[0, "z"])
p [0.5].concat(ints)
p [0.5].concat(I, mixed)
p [3].concat(floats), [3].concat(S)
p ["k"].concat(ints)
p [0.5].replace(ints), [0.5].replace(I), [0.5].replace(S)
p [3].replace(floats), [3].replace(F), [3].replace([1, 2.5])
p ["k"].replace(mixed), ["k"].replace([nil, :a])

# the value goes on as an Array of both kinds
a = [0.5].concat(ints)
a << "end"
p a, a[1] / 2, a.map(&:class)
p [3].replace(floats).first + 1

# the same kind
p [3].concat(I), [3].replace(I), [3].insert(0, *I), ["k"].concat(S), [0.5].replace(F)
p [3].concat([]), [3].replace([])

# no Array
begin
  p [3].concat(floats[0])
rescue TypeError => e
  puts e.message
end
