# A value-position conditional whose arm is a call no method answers, with
# a block argument checked ahead of the call: the arm raises where it runs,
# and the other arm's value is the conditional's.

h = { a: 3, b: 1 }
cbs = [proc { |a, b| a <=> b }]
z = h.empty? ? h.frobnicate(1, &cbs[0]) : h.keys
p z
w = h.size > 1 ? h.sort : h.frobnicate(&cbs[0])
p w
v = (h.size > 1 ? h.frobnicate(&cbs[0]) : h.keys rescue [$!.class, $!.name])
p v
p((h.empty? ? (h.frobnicate(1, &cbs[0])) : h.keys))
p((h.size > 1 ? h.sort : (h.frobnicate(&cbs[0]))))
p((h.empty? ? ((h.frobnicate(1, &cbs[0]))) : h.keys))
