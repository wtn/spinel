# A send by a run-time name that raises from its dispatch (ArgumentError
# for a count the method does not take, NoMethodError for another name)
# runs its arguments first, once, as CRuby does.
class P
  def two(a, b) = [a, b]
  def one(a) = a
end
class M
  def method_missing(m, *a) = [m, a]
  def pair(a, b) = [a, b]
end
$count = 0
def bump = $count += 1
def snd1(o, m) = o.__send__(m, bump)
def pub1(o, m) = o.public_send(m, bump)
def spl(o, m) = o.__send__(m, *[bump, bump, bump])
def kw(o, m) = o.__send__(m, k: bump)
def try
  r = (yield rescue $!.class)
  p [r, $count]
end
o = P.new
try { snd1(o, :one) }
try { snd1(o, :two) }
try { snd1(o, :zz) }
try { pub1(o, :two) }
try { pub1(o, :zz) }
try { spl(o, :two) }
try { spl(o, :zz) }
try { kw(o, :two) }
try { snd1(nil, :two) }
m = M.new
try { snd1(m, :pair) }
try { snd1(m, :zz) }

# The arguments run in their order: an Array or Hash argument's elements
# after the argument before it.
def mark(x) = (puts x; x)
def snd_ord(o, m) = o.__send__(m, mark(:a), [mark(:b)])
def snd_ord2(o, m) = o.__send__(m, mark(:c), { k: mark(:d) }, "#{mark(:e)}")
p((snd_ord(P.new, :two) rescue $!.class))
p((snd_ord(P.new, :zz) rescue $!.class))
p((snd_ord2(P.new, :one) rescue $!.class))

# A `&expr` runs after the arguments, before the raise.
def markb(x) = (puts :blk; x)
def snd_blk(o, m) = o.__send__(m, &markb(proc { 1 }))
def snd_blk2(o, m) = o.__send__(m, mark(:f), mark(:g), &markb(proc { 2 }))
p((snd_blk(P.new, :zz) rescue $!.class))
p((snd_blk(P.new, :one) rescue $!.class))
p((snd_blk2(P.new, :zz) rescue $!.class))
p((snd_blk2(P.new, :one) rescue $!.class))
