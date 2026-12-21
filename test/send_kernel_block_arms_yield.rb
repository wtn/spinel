# a send whose block yields to the caller's block takes no copy of it for tap or then
def forwarding(l, n) = l.send(n) { |x| yield(x) }
p forwarding([1], "tap") { |x| x.class }
p forwarding([1], "then") { |x| x.class }
