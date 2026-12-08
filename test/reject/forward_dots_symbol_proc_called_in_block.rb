# A literal block that runs a Proc held elsewhere with its values
# (`@p.call(*a)`) can run a Symbol's Proc, which reaches a `...` forwarder
# into a builtin as the one-value block the load phase makes; the forward is
# refused (CRuby raises ArgumentError).
def inner(...) = [5, 6].each_with_index(...)
def outer(...) = inner(...)
def st(&b) = (@p = b)
def w5 = outer { |*a| @p.call(*a) }
st(&:itself)
p((w5 rescue $!.class))
