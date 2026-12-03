# String#delete, #count and #squeeze with one set or more, and Array's and
# Hash's delete, reached through a send that forwards its block
# (`o.__send__(m, *a, &b)`) or through `o.delete(*a, &b)`: a String's sets
# leave the block unused, and an Array's or a Hash's delete calls it with a
# key that was not there
def snd(o, m, *a, &b) = o.__send__(m, *a, &b)
s = "hello world"
p snd(s, :delete, "lo", "o"), snd(s, :count, "lo", "o"), snd([1, 2, 2], :count) { |v| v > 1 }
k = ARGV.size
o = ["hello world", [1, 2, 2, 3], { a: 1, b: 2 }][k]
nb = nil
pb = proc { |x| [:none, x] }
p snd(o, :delete, "l"), snd(o, :delete, "l", &nb), snd(o, :delete, "l", &pb)
p snd(o, :count, "lo"), snd(o, :count, "lo", &nb), snd(o, :count, "lo", "o", &pb)
p snd(o, :delete, "lo", "o", &pb), snd(o, :squeeze, "l", &nb), snd(o, :squeeze, "a-z", "l") { }
a = [1, 2, 2, 3]
p snd(a, :delete, 2), snd(a, :delete, 9, &pb), snd(a, :delete, 9) { :x }, a
h = { a: 1, b: 2 }
p snd(h, :delete, :a), snd(h, :delete, :z, &pb), h
def dl(o, *a, &b) = o.delete(*a, &b)
def ct2(o, x, y, &b) = o.count(x, y, &b)
p dl(o, "l"), dl(o, "lo", "o"), ct2(o, "lo", "o"), ct2(o, "lo", "o", &nb)
