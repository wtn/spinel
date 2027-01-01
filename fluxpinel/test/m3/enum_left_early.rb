def gen = Enumerator.new { |y| begin; y << 1; y << 2; y << 3; ensure; puts "closed"; end }

p gen.any? { true }, gen.all? { false }, gen.none? { true }
p gen.find { |x| x == 2 }, gen.find_index { |x| x == 2 }, gen.take_while { |x| x < 2 }
p gen.each { |x| break x }, gen.map { |x| break x }, gen.each_slice(2) { |x| break x }
p (gen.each { raise "in the block" } rescue $!.message)
p catch(:out) { gen.select { |x| throw :out, x } }

def first_of(e) = e.each { |x| return x }
p first_of(gen)

pattern = Object.new
def pattern.===(x) = raise("in ===")
p (gen.any?(pattern) rescue $!.message)
p gen.find { |x| gen.any? { |z| z == 2 } && x == 2 }

pairs = [3, 4].each_with_index
p pairs.any? { |x| x == 4 }, pairs.all? { |x| x > 2 }, pairs.none? { |x| x == 0 }, pairs.one? { |x| x == 4 }
p pairs.map { |x| x }, pairs.count { |x| x == 3 }, pairs.find_index { |x| x == 4 }
p pairs.flat_map { |x| [x] }, pairs.filter_map { |x| x }, pairs.take_while { |x| x < 4 }, pairs.uniq { |x| x / 3 }
p pairs.map { |x, i| [x, i] }, pairs.map { |*x| x }, pairs.each { |x| p x }
p pairs.find { |x| x == [4, 1] }, pairs.select { |x| x == [4, 1] }, pairs.partition { |x| x == [3, 0] }
p pairs.select.each { |x| x == [3, 0] }, pairs.map(&->(x, i) { x * i })
p [3, 4].each_with_object(:memo).map { |x| x }, { a: 1 }.each_with_index.map { |x| x }, { a: 1 }.each.map { |x| x }

several = Enumerator.new { |y| y.yield 1, 2; y.yield 3, 4 }
p several.map { |x| x }, several.select { |x| x == [3, 4] }, several.min_by { |x| -x.sum }
several.take_while { true }.each { |x| p x }
