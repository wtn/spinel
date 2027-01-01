# Hash#merge on a value of mixed type, beside a Struct's or a Data's member named merge.
Pair = Struct.new(:merge)
Point = Data.define(:merge)

def try
  yield
rescue TypeError, NoMethodError, ArgumentError => e
  e.class
end

hash = [{ a: 1 }, Pair.new(4), nil][ARGV.size]
pair = [Pair.new(4), { a: 1 }][ARGV.size]
array = [[1], { a: 1 }][ARGV.size]
none = [nil, { a: 1 }][ARGV.size]
other = { z: 1 }
p pair.merge, Point.new(merge: 2).merge
p hash.merge, hash.merge({ b: 2 }), hash.merge({ b: 2 }, { "c" => 3 })
p hash.merge({ a: 2 }) { |_, a, b| a + b }
p hash.merge(b: 2), hash.merge(**hash, c: 1), hash&.merge(other)
p hash.merge(*[other, { c: 2 }]), hash.merge(*[other, { c: 2 }], q: 3), hash.merge(*[])
p hash.merge({ b: 2 })[:b], hash.merge({ b: 2 }).keys, hash
p try { hash.merge(5) }, try { hash.merge(nil) }, try { hash.merge(other, 5) }
p try { array.merge({ b: 2 }) }, try { none.merge({ b: 2 }) }, none&.merge({ b: 2 })
p try { pair.merge({ b: 2 }) }
60.times { |i| hash = hash.merge(*[{ "k#{i}" => "v#{i}" }, { i => "w" * 3 }], last: i) }
p hash.size, hash["k37"], hash[37], hash[:last]
p IO.popen(["echo", "hi", { err: File::NULL }]) { |io| io.read }
