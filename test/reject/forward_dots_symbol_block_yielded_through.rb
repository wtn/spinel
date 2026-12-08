# A literal block that yields to the caller's block hands that block on, so
# a Symbol's block given to the caller reaches a `...` forwarder into a
# builtin as the one-value block the load phase makes; the forward is
# refused (CRuby raises ArgumentError).
def inner(...) = [5, 6].each_with_index(...)
def outer(...) = inner(...)
def w3 = outer { |*a| yield(*a) }
p((w3(&:itself) rescue $!.class))
