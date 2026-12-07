# A Hash's default proc read with default_proc and called with another
# Hash stores into that Hash: one of the same layout (a Hash subclass
# instance too), and one of another layout through a copy written back.

class PH < Hash; end
d = PH.new { |h, key| h[key] = key.to_s * 2 }
q = d.default_proc
s = {a: 1}
p q.call(s, :b), s
o = PH.new
p q.call(o, :c), o, o.class
pp = {1 => 2}
pp[:z] = 3
p q.call(pp, :d), pp
e = Hash.new { |h, key| h[key] = key.to_s * 3 }
w = {x: 0}
p e.default_proc.call(w, :w), w
p d[:m], d
