# A predicate that has no block form (key?, has_key?, member?, value?,
# has_value?, start_with?, end_with?) called with `&b` on a boxed receiver:
# it answers as the call without the block, with a written argument and
# with a splat, with and without a block given.
def t = (yield) rescue [$!.class, $!.message]
def k1(o, k, &b) = o.key?(k, &b)
def k2(o, *args, &b) = o.key?(*args, &b)
def hk(o, k, &b) = o.has_key?(k, &b)
def mb(o, k, &b) = o.member?(k, &b)
def v1(o, v, &b) = o.value?(v, &b)
def hv(o, *args, &b) = o.has_value?(*args, &b)
def sw(o, s, &b) = o.start_with?(s, &b)
def ew(o, *args, &b) = o.end_with?(*args, &b)
def sd(o, m, *args, &b) = o.__send__(m, *args, &b)
vals = [{ a: 1 }, [3, 1, 2], "abc"]
h = vals[0]; a = vals[1]; s = vals[2]
p t { k1(h, :a) }, t { k1(h, :b) }, t { k2(h, :a) }, t { k2(h, :a) { 1 } }, t { hk(h, :a) }
p t { mb(h, :a) }, t { mb(a, 3) }, t { mb(a, 9) { 1 } }
p t { v1(h, 1) }, t { hv(h, 2) }, t { hv(h, 1) { 1 } }
p t { sw(s, "a") }, t { sw(s, "b") }, t { ew(s, "c") }, t { ew(s, "bc") { 1 } }
p t { sd(h, :key?, :a) }, t { sd(a, :member?, 1) }, t { sd(s, :start_with?, "ab") }, t { sd(h, :value?, 1) { 1 } }
p t { sw(a, "a") }.first, t { k2(h) }.first
