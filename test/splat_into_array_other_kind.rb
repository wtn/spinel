# a splat of another kind into an Array literal or a built Array, and splats onto a boxed receiver
class Ob
  def inspect = "#<ob>"
end

XI = [1, 2]
XF = [0.5]

def n(v) = v
n("q")

p [1, 2].insert(1, *Ob.new)
p [1, 2].insert(-2, *Ob.new, *nil).size
p [*XI].insert(n(0), *Ob.new, 7)
p XI.sort.push("a", *XI)
p XI.sort.push([9], *[])
p XI.reverse.push(*("a".."b"), {a: 1})
p XI.sort.unshift([9], *XI)
p XI.sort << [9]
p((XI.sort << [9]).push(*XF))
p XI.sort.push(1..2)
p [2, 1].map { |q| q }.insert(1, [9], 1, *[])

# (a splat of the Array's own kind)
a = [1.5]
p a.insert(1, *XF)
p a.insert(-2, 3.5, *XF, *XF)
p [2.5].dup.insert(1, *XF)
p [1.5].insert(1, *[nil, 2.5])

# a boxed receiver
x = n([1])
v = [3]
p x.unshift(*v, *v)
p x.unshift(*v, "a")
p x.unshift(*nil, "b")
p x.prepend(*[], 2, *[4, 5], 6)
p n(XI).dup.unshift(*n(XI), *XF)

def t(r, v)
  p r.unshift(*v, 2)
rescue StandardError => e
  puts "#{e.class}: #{e.message}"
end

t(n("s"), v)
t(n(nil), v)
t(n([1, "f"].freeze), v)
