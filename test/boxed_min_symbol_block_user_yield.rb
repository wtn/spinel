# `x.min(&:sym)` on a boxed receiver calls a class's own min with the one
# value it yields, and compares two for an Array
class A0; def min = yield(5); end
class B0; def min = yield(8); end

x = [A0.new, B0.new, 3][ARGV.size]
p x.min(&:to_s)
y = [B0.new, [3, 1]][ARGV.size]
p y.min(&:succ)
