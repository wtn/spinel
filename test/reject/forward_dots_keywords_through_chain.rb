# Keywords reaching a `...` forwarder into a builtin through an outer `...`
# forwarder are refused: the rest the forwarder would take passes them on
# as a positional Hash (`lines` raises TypeError where CRuby takes chomp:).
def inner(...) = "a\nb\n".lines(...)
def outer(...) = inner(...)
p outer(chomp: true)
