# `for *x in xs` takes each element as `*x = element` does
a = [1, 2]
a[4] = 5
for *x in a
  r ||= 0
  r += 1
  p [x]
  redo if r == 1
end
p x

for *y in [[1, 2], [], [[3]], nil, "s", 2.5]
  p y, y.size
end
for *z in { a: 1, b: 2 }
  p z
end
for *w in 1..3
  next if w == [2]
  p w
end
for *v in "a".."c" do p v end
n = 0
for * in [7, 8]
  n += 1
end
p n
for *@iv in [[1, :b]]
  p @iv
end
for *$gl in [4, [5]] do p $gl end
def m(rows)
  for *row in rows
    return row if row.size > 1
  end
  nil
end
p m([[1], [2, 3]]), m([])
p(for *q in [1] do end)
# no element: no target is assigned
@none = 5
for *@none in []
end
for *@none in {}
end
for *@none in Array.new
end
for *@none in Array[]
end
for *@none in Hash.new(0)
end
p @none
