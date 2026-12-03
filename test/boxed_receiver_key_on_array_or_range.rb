# key? and has_key? are a Hash's. On a boxed Array or Range they raise
# NoMethodError, with a Symbol, String, Integer, Float and nil argument,
# directly, through a method's parameter and through a send with a block
# pass; include?, member? and value? beside them are as before.
def t = (yield) rescue [$!.class, $!.message]
def k0(o, k) = o.key?(k)
def hk(o, k) = o.has_key?(k)
vals = [{ a: 1 }, [3, 1, 2], "abc", 5, nil, :s, 1.5, (1..3), { "s" => 1 }, { 1 => 2 }, ["a"], [:a], [1.5], (1.0..2.0), ("a".."c"), [nil, 1, "x"]]
vals.each do |o|
  p t { o.key?(:a) }, t { o.has_key?(:a) }, t { o.key?("s") }, t { o.has_key?(1) }, t { o.key?(1.5) }, t { o.key?(nil) }
  p t { k0(o, :a) }, t { hk(o, "s") }, t { k0(o, 1) }
  p t { o.include?(1) }, t { o.member?(:a) }, t { o.value?(1) }
end
def bp(o, m, *a, &b) = o.__send__(m, *a, &b)
vals.first(2).each { |o| p t { bp(o, :key?, :a) }, t { bp(o, :has_key?, :a) { 1 } } }
p t { bp(vals[7], :key?, 1) }
