# redo in a block of Thread.new, Fiber.new, Enumerator.new, define_method or a
# lazy stage runs the body again with its parameters as they are

n = 0
p Thread.new(5) { |x| n += 1; x += 1; redo if n < 3; [x, n] }.value

n = 0
t = Thread.new do
  begin
    n += 1
    redo if n < 3
  ensure
    n += 10
  end
  n
end
p t.value

n = 0
t = Thread.new { n += 1; begin; raise "a" if n < 3; rescue; redo; end; n }
p t.value

# an enclosing block keeps its own redo
n = 0
m = 0
[1, 2].each do |x|
  m += 1
  p Thread.new { n += 1; redo if n < 3; n }.value
  redo if m < 2
  p x
end

n = 0
f = Fiber.new { |x| y = Fiber.yield(x); n += 1; redo if n < 3; [x, y] }
p f.resume(1), f.resume(2), f.resume(3), f.resume(4)

n = 0
p Enumerator.new { |y| n += 1; y << n; redo if n < 3; y << :end }.to_a

class K
  define_method(:sum) { |a| a += 1; redo if a < 9; a }
  define_method(:args) { |a = 1, *r, k: 2| @n = @n.to_i + 1; a += 1; redo if @n < 3; [a, r, k] }
  define_method(:pair) { |(a, b), c| @m = @m.to_i + 1; a += 1; redo if @m < 3; [a, b, c] }
  define_method(:done) { @d = @d.to_i + 1; return @d if @d == 3; redo }
  define_method(:ens) do
    @e = @e.to_i + 1
    begin
      redo if @e < 3
    ensure
      puts "ensure #{@e}"
    end
    @e
  end
end
k = K.new
p k.sum(4), k.args, k.args(4, 5, k: 6), k.pair([1, 2], 3), k.done, k.ens

n = 0
p [1, 2].lazy.map { |x| n += 1; x += 1; redo if n < 3; x }.to_a
n = 0
p [1, 2].lazy.map { |x| n += 1; next 0 if n == 4; redo if n < 3; x }.to_a
n = 0
p [1, 2, 3].lazy.map { |x| n += 1; redo if n < 3; x }.select { |x| n += 1; redo if n.odd?; x > 1 }.to_a
n = 0
p [1, 2].lazy.take_while { |x| n += 1; redo if n < 3; x < 2 }.to_a
n = 0
p [1, 2].lazy.drop_while { |x| n += 1; redo if n < 3; x < 2 }.to_a
n = 0
p [1, 2].lazy.flat_map { |x| n += 1; redo if n < 3; [x, n] }.to_a
n = 0
p (1..).lazy.filter_map { |x| n += 1; redo if n < 3; x if x > 1 }.first(2)
