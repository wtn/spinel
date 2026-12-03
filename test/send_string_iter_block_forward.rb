# a String method reached through a send that forwards its block
# (`o.__send__(m, *a, &b)`) or through `o.m(x, &b)`, on a value of several
# classes: with a nil block, or none, the blockless form; with one, the block
k = ARGV.size
o = ["hello world", [1, 2, 3], (1..4), { a: 1, b: 2 }][k]
pb = proc { |x| x }
nb = nil
def sn(o, m, *a, &b) = o.__send__(m, *a, &b)
def ps(o, m, *a, &b) = o.public_send(m, *a, &b)
p sn(o, :scan, /o/), sn(o, :scan, /o/, &nb), sn(o, :scan, /o/, &pb)
p sn(o, :split, " ", &nb), sn(o, :split, " "), sn(o, :split, " ", &pb)
p sn(o, :each_line, &nb).to_a, sn(o, :each_line).to_a, ps(o, :each_line, &nb).to_a
p sn(o, :gsub, "o", "0", &nb), sn(o, :sub, "o", "0", &nb), sn(o, :gsub, "o") { "0" }
p sn(o, :chars, &nb).size, sn(o, :bytes, &nb).size, sn(o, :lines, &nb), sn(o, :each_char, &nb).to_a.size
p sn(o, :each_byte, &nb).to_a.size, sn(o, :scan, "l"), ps(o, :scan, /l+/), ps(o, :split, &nb)
p sn(o, :upcase, &nb), sn(o, :center, 15, &nb), sn(o, :start_with?, "he", &nb), sn(o, :include?, "lo", &pb)
p sn(o, :tr, "lo", "01", &nb), sn(o, :squeeze, &pb), sn(o, :each_grapheme_cluster, &nb).to_a.size
s = +"hello"
p sn(s, :slice!, 1, &pb), s, sn(+"abc", :reverse!, &pb), sn(+"abc", :reverse!, &nb)
r = []
p sn(o, :split, " ") { |x| r << x }, sn(o, :scan, /l/) { |x| r << x }, r
def sc(o, &b) = o.scan(/o/, &b)
def sp(o, &b) = o.split(" ", &b)
def el(o, &b) = o.each_line(&b)
p sc(o), sp(o), el(o).to_a
r = []
p sc(o) { |x| r << x }, sp(o) { |x| r << x }, r
t = "hello world"
def sc2(s, &b) = s.scan(/o/, &b)
p sc2(t), sc2(t) { }
