# The value of a with_index with a block, where a module prepended to Enumerator has a with_index that calls super: what
# the Enumerator walks, or the block's values for a map's.
module Forward
  def with_index(offset = 0) = super
end
Enumerator.prepend(Forward)

e = { a: 1, b: 2 }.each
r = e.with_index(1) { |v, i| v * i }
p r, r.class, r.size
p e.with_index { |v, i| i }.keys
p [7, 8].map.with_index(1) { |v, i| v * i }
m = [7, 8].map
p m.with_index(1) { |v, i| v * i }.sum
p [7, 8].each.with_index(1) { |v, i| v * i }
p "ab".each_char.with_index { |v, i| v * i }
p (1..3).each.with_index { |v, i| v }
p [7, 8].select.with_index { |v, i| i == 1 }
p m.with_index(1) { |v, i| break [v, i] if i == 2 }
e.with_index(1) { |(k, v), i| p [k, v, i] }
p m.with_index(1).to_a
def run(en) = en.with_index(2) { |v, i| v + i }
p run(m)
p run([1.5].each), run(3.times)
