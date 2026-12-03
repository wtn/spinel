# sort, sort!, min, max and minmax with a `&cmp` argument on a boxed
# receiver: an Array parameter called with an Integer Array and a String
# Array, and an Array read out of a mixed Array. The comparator is a boxed
# local that is nil or a Proc, or is read from an Array.
def order(xs, desc)
  cmp = nil
  cmp = proc { |a, b| b <=> a } if desc
  xs.sort(&cmp)
end
p order([3, 1, 2], true), order(%w[b a c], true), order([3, 1, 2], false), order(%w[b a c], false)

def top(xs, desc)
  cmp = nil
  cmp = proc { |a, b| b <=> a } if desc
  [xs.max(&cmp), xs.min(&cmp), xs.minmax(&cmp)]
end
p top([3, 1, 2], true), top(%w[b a c], true), top([3, 1, 2], false)

def by(xs, c) = xs.sort(&c)
cbs = [proc { |a, b| b <=> a }, nil]
p by([3, 1, 2], cbs[0]), by(%w[b a c], cbs[0]), by([3, 1, 2], cbs[1])

def in_place(xs, c) = xs.sort!(&c)
ia = [3, 1, 2]
sa = %w[b a c]
in_place(ia, cbs[0])
in_place(sa, cbs[0])
p ia, sa

box = [[5, 9, 7], "str"]
r = box[0]
p r.sort(&cbs[0]), r.sort(&cbs[1])
p r.max(&cbs[0]), r.min(&cbs[0]), r.minmax(&cbs[0])
p r.max(&cbs[1]), r.min(&cbs[1]), r.minmax(&cbs[1])
p r.max(2, &cbs[0]), r.min(2, &cbs[0])
p(r.sort { |a, b| b <=> a }, r.max(2) { |a, b| b <=> a })

def count_top(xs, c) = xs.max(2, &c)
p count_top([3, 1, 2], cbs[0]), count_top(%w[b a c], cbs[0])
p r

# a boxed receiver from a lambda that assigns the comparator's local
c3 = [nil, 1][0]
rows = [[3, 1, 2], %w[b a c]]
pick = ->(i) { c3 = proc { |a, b| b <=> a }; rows[i] }
p pick.call(0).sort(&c3)
c3 = [nil, 1][0]
p pick.call(1).max(&c3)
