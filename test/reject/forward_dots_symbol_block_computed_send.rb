# A send of a computed name can call any forwarder, with a Symbol's block
# too, so such a program keeps the refusal (CRuby raises ArgumentError).
def inner(...) = [5, 6].each_with_index(...)
def outer(...) = inner(...)
n = :outer
p((send(n, &:itself) rescue $!.class))
