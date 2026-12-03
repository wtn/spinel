# ENV takes a String key alone: key?, has_key?, include? and member? with a
# Symbol, an Integer or nil raise TypeError on a boxed ENV, directly,
# through a parameter and through a send, and on ENV written out. A String
# key is looked up in the environment.
def t = (yield) rescue [$!.class, $!.message]
def bp(o, m, *a, &b) = o.__send__(m, *a, &b)
def k0(o, k) = o.key?(k)
ENV["SPX_T"] = "1"
vals = [{ a: 1 }, ENV, [1]]
o = vals[1]
p t { o.key?(:a) }, t { o.has_key?(:a) }, t { o.key?("SPX_T") }, t { o.has_key?("NOPE_X") }, t { o.key?(1) }, t { o.key?(nil) }
p t { k0(o, "SPX_T") }, t { k0(o, :a) }, t { bp(o, :key?, "SPX_T") }, t { bp(o, :key?, :a) }, t { bp(o, :has_key?, 2) { 1 } }
p t { o.include?("SPX_T") }, t { o.member?(:a) }, t { o.include?(:a) }
p t { ENV.key?(:a) }, t { ENV.key?("SPX_T") }
