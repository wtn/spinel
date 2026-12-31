# A pattern (a, b) in a parameter list takes its values after the defaults
# ran, so a default reads nil in its names.
def after((a, b), c = a) = [a, b, c]
p after([1, 2]), after([1, 2], 3)

def rest(x, (a, *b), c = [x, a, b], d = c) = [x, a, b, c, d]
p rest(0, [1, 2, 3]), rest(0, [1, 2, 3], 4)

def post((a, b), c = a, (d, (e, f))) = [a, b, c, d, e, f]
p post([1, 2], [3, [4, 5]]), post([1, 2], 0, [3, [4, 5]])

def key((a, b), c: a, d: 7) = [a, b, c, d]
p key([1, 2]), key([1, 2], c: 3)

def assigned((a, b), c = (a = 9; a)) = [a, b, c]
p assigned([1, 2])

def closure((a, b), c = -> { a }) = [a, b, c.call]
p closure([1, 2])

def splat((a, b), *r, (c, d)) = [a, b, r, c, d]
p splat([1, 2], 3, 4, [5, 6]), splat([1, 2], [5, 6])

def left((a, b), c = (return [:left, a, b] if true)) = :body
p left([1, 2]), left([1, 2], 3)

# to_ary runs after the defaults
class Pair
  def initialize(name) = @name = name
  def to_ary = (puts "to_ary #{@name}"; [@name, 8])
end
def order((a, b), c = (puts "default"; a), *r, (d, e), k: (puts "key"; d), &blk) = [a, b, c, r, d, e, k, blk]
p order(Pair.new(1), Pair.new(2))

# a missing keyword raises before to_ary
def needs((a, b), k:) = [a, b, k]
begin
  needs(Pair.new(3))
rescue ArgumentError => e
  p e.message
end

pr = proc { |(a, b), c = a| [a, b, c] }
p pr.call([1, 2]), pr.call([[1, 2]]), pr.call([1, 2], 3), pr.call
la = ->((a, (b, z)), c = b, k: z) { [a, b, z, c, k] }
p la.call([1, [2, 3]])
p [[[1, 2], 3]].map { |(a, b), c, d = a| [a, b, c, d] }
p({ x: [1, 2] }.map { |k, (a, b), c = b| [k, a, b, c] })

class Holder
  define_method(:take) { |(a, b), c = a| [a, b, c] }
end
p Holder.new.take([1, 2])
