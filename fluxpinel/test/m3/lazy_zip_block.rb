# Lazy#zip with a block and no list gives the block each value, and several
# values of one step as one Array
several = Enumerator.new do |y|
  y << 1
  y.yield(2, 3)
  y.yield
  y << [4, 5]
end
show = ->(x) { p x }

p [1, 2].lazy.zip { |x| p x }
p several.lazy.zip { |x| p x }
p several.lazy.zip(&show)
p several.lazy.zip(&method(:p))
several.lazy.zip { |x, y| p [x, y] }
several.lazy.zip { |*x| p x }
[7, 8].each_with_index.lazy.select { |x| x }.zip { |x| p x }
{ a: 1 }.lazy.zip { |k, v| p k, v }

# a source without an end stops at a break
p((1..).lazy.map { |x| x * 2 }.zip { |x| break x if x > 5 })

# with a list, and without a block, as before
p [1, 2].lazy.zip([3]) { |x| p x }
p several.lazy.zip.to_a
p (1..).lazy.zip(4..).first(2)
