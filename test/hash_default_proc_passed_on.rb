# The default proc of Hash.new as a lambda passed on through `&b`, or a Method.
def make(&b) = Hash.new(&b)
def anon(&) = Hash.new(&)
def again(&b) = make(&b)
def sized(&b) = Hash.new(capacity: 4, &b)
def with_default(d, &b) = Hash.new(d, &b)
def key(h, k) = k
def one(x) = x
def store(h, k) = h[k] = [k, h.size]

p make(&->(h, k) { k })[3]
p anon(&->(h, k) { [k] })["a"]
p again(&->(h, k) { h[k] = k.to_s })[:b]
p sized(&->(h, k) { k * 2 })[4]
h = make(&->(hash, k) { hash[k] = k + 1 })
h[1]
p h, h.default_proc.lambda?
p make[3], make { |_, k| k }[5], with_default(7)[1]

[-> { make(&->(x) { x }) }, -> { anon(&->(x) { x }) }, -> { again(&->(a, b, c) { a }) },
 -> { with_default(7, &->(a, b) { b }) }, -> { make(&method(:one)) }].each do |l|
  l.call
  puts "no error"
rescue ArgumentError, TypeError => e
  puts "#{e.class}: #{e.message}"
end

p Hash.new(&method(:key))[4], make(&method(:key))["k"]
g = {}
g.default_proc = method(:store)
g[:a]
g["b"]
p g

# a parameter that another call or its default types
def twice(h, k) = k
def opt(h, k = 2) = k
p twice(1, 2)
p Hash.new(&method(:twice))["a"], make(&method(:twice))["b"]
p Hash.new(&method(:opt))["c"], make(&method(:opt))[:d]
