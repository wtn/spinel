# A send by a run-time name that no method of the program takes at its
# argument count compiles, and raises where it runs: ArgumentError for a
# name the receiver's class defines, NoMethodError for nil.
class P
  def two(a, b) = [a, b]
end
def snd1(o, m, x) = o.__send__(m, x)
def pub4(o, m, w, x, y, z) = o.public_send(m, w, x, y, z)
def blk0(o, m) = o.send(m) { 1 }
o = P.new
p((snd1(o, :two, 1) rescue [$!.class, $!.message]))
p((pub4(o, :two, 1, 2, 3, 4) rescue [$!.class, $!.message]))
p((blk0(o, :two) rescue [$!.class, $!.message]))
p((snd1(nil, :two, 1) rescue [$!.class, $!.message]))
x = snd1(o, :two, 1) rescue 7
p x
