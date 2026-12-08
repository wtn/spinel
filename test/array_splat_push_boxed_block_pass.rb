# push and unshift with a splat and a `&x` pass of a boxed local: the splat
# spreads, nil, a Proc and a Symbol pass, and another value is TypeError.
def fwd(o, x, *a) = o.push(*a, &x)

def fwd_stmt(o, x, *a)
  o.unshift(*a, &x)
  o
end

p fwd([1], nil, 2, 3), fwd([1], proc { 0 }, 2), fwd([1], :to_s, 4, 5, 6, 7, 8)
begin
  fwd([1], 5, 2)
rescue TypeError => e
  p e.message
end
p fwd_stmt([1], nil, 2, 3, 4, 5, 6), fwd_stmt([1], :x)
begin
  fwd_stmt([1], "s", 2)
rescue TypeError => e
  p e.message
end
p fwd(["a"], nil, "b", "c", "d", "e", "f")
