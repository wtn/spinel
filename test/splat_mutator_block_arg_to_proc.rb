# spinel: gc-stress
# An Array mutator with a splat and a `&x` argument, in a program with a
# class of its own that defines to_proc: the argument is converted once the
# arguments have run (the program's to_proc runs, a value with no conversion
# raises TypeError), nil passes no block, and the mutator spreads the splat.
class C
  def to_proc = (puts "to_proc"; proc { |*a| :c })
end

class D
  def to_proc = 5
end

def g(o, x, *a) = o.push(*a, &x)
def u(o, x, *a) = o.unshift(*a, &x)
def ins(o, x, *a) = o.insert(1, *a, &x)
def cat(o, x, *a) = o.concat(*a, &x)

p g([1], nil, 2, 3)
p g([1], C.new, 4)
p g([], proc { }, 5, 6)
p g([3], :x, 5)
p u([9], C.new, 7, 8)
p u([9], nil)
p ins([1, 2], C.new, :a, :b)
p cat([1], nil, [2], [3, 4])
p cat([1], C.new, [5])

[D.new, 7, "s", [1]].each do |bad|
  begin
    p g([4], bad, 1)
  rescue TypeError => e
    puts e.message
  end
end

# a typed `&x` that may be nil: nil passes no block, a C runs its to_proc
def t(o, x) = o.push(9, &x)
p t([1], C.new)
p t([2], nil)
