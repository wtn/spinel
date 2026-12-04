# upto with a forwarded block on a receiver that may be a String or an
# Integer: through a method_missing forwarder, a send forwarder and a
# method's own &b, each pass yields the String or the Integer
class W
  def initialize(o) = @o = o
  def method_missing(n, *a, &b) = @o.__send__(n, *a, &b)
  def respond_to_missing?(n, p = false) = @o.respond_to?(n, p)
end
k = ARGV.size
r = []
W.new(["a", 1][k]).upto("c") { |c| r << c }
"1".upto("3") { |c| r << c.to_i }
p r

def snd(o, n, *a, &b) = o.__send__(n, *a, &b)
s = []
snd(["x", 1][k], :upto, "z") { |c| s << c }
snd([2, "q"][k], :upto, 4) { |i| s << i * 10 }
p s

def up(o, x, &b) = o.upto(x, &b)
t = []
up(["aa", 1][k], "ac") { |c| t << c }
up([7, "q"][k], 9) { |i| t << i }
p t

def down(o, x, &b) = o.downto(x, &b)
d = []
down([3, "q"][k], 1) { |i| d << i }
p d

# with no block, the forwarders answer the walk's Enumerator (each arm of
# the send's split by a.size), and so does an Integer's times and downto
e = []
e << snd(["a", 1][k], :upto, ["c", 3][k]).to_a
e << snd([1, "a"][k], :upto, [3, "c"][k]).to_a
e << snd(5, :upto, 2).to_a << snd(3, :times).to_a << snd(5, :downto, 3).to_a
e << snd(["a\nb", 1][k], :each_line).to_a
e << up(["a", 1][k], "b").to_a << up(1, 3).to_a
p e
def tms(o, &b) = o.times(&b)
w = []
tms([2, "q"][k]) { |i| w << i }
p w, tms([3, "q"][k]).to_a
