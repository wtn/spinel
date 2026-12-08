# A `...` forwarder into a builtin on another receiver, called with
# different numbers of arguments, hands each call's arguments on.
def total(a, ...) = a.sum(...)
p total([1, 2])
p total([1, 2], 10)
