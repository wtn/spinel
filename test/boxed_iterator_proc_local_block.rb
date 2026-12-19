# An iterator with a Proc or Method local as its block, on a receiver that
# may be an Array or a Hash: the callable runs for each value, as a literal
# block's body would.
x = [[4, 1, 3, 2], { a: 1, b: 2 }][ARGV.size]
y = [{ a: 1, b: 2 }, [5, 6]][ARGV.size]
b = proc { |s| p s }
p x.each_slice(2, &b)
p y.each_slice(1, &b)
r = []
c = proc { |s| r << s.size }
x.each_cons(2, &c)
p r
m = method(:p)
x.each_slice(3, &m)
