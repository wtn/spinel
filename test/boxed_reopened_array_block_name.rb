# A name Array's reopening defines, run with a block through a boxed
# receiver, runs the definition; a Hash's and a Range's do the same.
class Array
  def map(*a) = a.size
  def select = :sel
  def reject = :rej
  def each_slice(n) = :slice
  def flat_map = :fm
end
class Hash
  def select = :hsel
  def map = :hmap
end

x = [[1, 2], 5][ARGV.size]
p x.map { |v| v }
p x.map(1) { |v| v }
p x.select { |v| v }
p x.reject { |v| v }
p x.each_slice(1) { |v| v }
p x.flat_map { |v| v }
h = [{a: 1}, 5][ARGV.size]
p h.select { |k, v| v }
p h.map { |k, v| k }
r = [[1, 2], 5][ARGV.size + 1]
p [3, 4].map { |v| v }
p({b: 2}.select { |k, v| v })
