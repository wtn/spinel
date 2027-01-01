# `**k` of an empty Hash passes no argument to a builtin method, beside a splat too.
S = Struct.new(:a, :b)
k = {}
full = { z: 1 }
h = { a: { b: 1, full => 2 } }
v = [:a, :b]
p h.dig(*[:a, :b], **k), h.dig(*v, **k), h.dig(*[:a], **full)
p [[1, 2]].dig(*[0, 1], **k), S.new([7]).dig(*[:a, 0], **k)
p [1].push("s", *[2], **k), [1].unshift("s", *[2], **k), [1].insert(1, "s", *[2], **k)
p [1].push("s", *[2], **full), [1].unshift(*[2], **full), [1].insert(1, *[2], **full)

def list(n) = Array.new(n) { |i| i + 1 }
one = [1]
p [1, 5].insert(1, *one, **k), [1, 5].insert(1, *list(2), **k), [1, 5].insert(1, *one, **full)
p [3, 4, 5].values_at(*one, **k), [3, 4, 5].values_at(0, *list(2), **k), h.values_at(*v, **k)
p S.new(1, 2).values_at(*one, **k), h.fetch_values(*[:a], **k)
p [1, 2].zip(*[[3, 4]], **k), [1, 2].zip(*[one], **k), [1].product(*[one, [2]], **k)
rows = [one, [2, 3]]
p [1, 2].zip(*rows, **k), [1].product(*rows, **k), [1].union(*rows, **k)
p [1, 4].difference(*rows, **k), [1].intersection(*[one], **k)
p [3, 1].first(*[1], **k), [1, 2].include?(*[1], **k), "abc".delete(*["a"], **k), 12.pow(*[2], **k)

# the operands run once, from the left
i = 0
n = -> { i += 1 }
p [0, 0, 0].insert(n.(), *[n.(), n.()], **(n.(); k)), i
p [0].push(*[n.(), n.()], n.(), **(n.(); k)), i

# a literal receiver widens for what the list brings
words = ["a"]
p [1, 5].insert(1, *[*words, 2]), [1].unshift(0, *words)

begin
  h.dig(*[], **k)
rescue ArgumentError => e
  puts e.message
end
begin
  "hello".index(*["l"], **full)
rescue TypeError => e
  puts e.message
end
