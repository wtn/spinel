require_relative "yieldhash"
p YieldHash.one({a: 2}) { |value, **kw| [value, kw] }
p YieldHash.two({a: 3}) { |n, value, **kw| [n, value, kw] }
p YieldHash.one({}) { |*values, **kw| [values, kw] }
p YieldHash.one({a: 4}) { |value| value }
p YieldHash.two(5) { |a, b| [a, b] }
p YieldHash.one({a: 6}) { |*values, **kw| [values, kw] }
p YieldHash.two({a: 7}) { |*values, **kw| [values, kw] }
def capture(*values, **kw)
  [values, kw]
end
p YieldHash.one({a: 8}, &method(:capture))
p capture(a: 9)
# A Hash proc reads no keyword mark: the yield leaves none for the next call
def box(x) = [x, 1][0]
collect = proc { |*values, **kw| [values, kw] }
by_key = {x: 1}.to_proc
p YieldHash.one({a: 10}, &by_key)
p box([{a: 11}]).map(&collect)
p YieldHash.one({a: 12}, &by_key)
p box(collect).call(k: 13)
