# One forwarder `def f(o, m, *a, &b) = o.__send__(m, *a, &b)` reaching two
# or more names over receivers of several kinds: a call with no block runs
# the name's blockless form, an argument in the splat is its argument, and a
# pattern is matched with ===.
def f(o, m, *a, &b) = o.__send__(m, *a, &b)
p f(1..3, :any?), f(1..0, :any?), f(1..3, :all?), f(1..0, :none?)
p f([4, 1], :map).class, f([4, 1], :select).class, f([4, 1], :find).class
p f([1, 2], :sum), f([1.5, 2], :sum), f([1, 2], :sum, 10), f([3, 1], :sort), f([1, 2], :to_a)
p f([3, 1], :minmax), f([[1, 2]], :to_h), f([3, 1], :count), f([3, 1], :uniq), f({ x: 1 }, :size)
p f([1, 2, 3], :map) { |x| x * 2 }, f([1, 2, 3], :sum) { |x| x * 10 }, f(1..3, :all?) { |x| x > 1 }
p f(["a", "b"], :max), f(["a", "b"], :min), f([3, 1], :max, 1), f([3, 1], :one?), f({ x: 1 }, :size)
p f([1, 2], :all?, Integer), f([1, 2], :any?, 2..3), f(["ab", "c"], :none?, /z/), f(1..3, :any?), f([1], :size)
p f([4, 1], :select), f([4, 1], :select) { |v| v > 1 }
