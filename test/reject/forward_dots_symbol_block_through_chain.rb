# A Symbol's block (`&:itself`) reaching a `...` forwarder into a builtin
# through an outer `...` forwarder is refused: the block the load phase
# makes of it takes the first yielded value alone, where CRuby's Symbol
# Proc takes each one (each_with_index(&:itself) raises ArgumentError).
def i(...) = [5, 6].each_with_index(...)
def o(...) = i(...)
p((o(&:itself) rescue $!.class))

# Past four outer forwarders the chain is not followed, and is refused too.
def f0(...) = [5, 6].each_with_index(...)
def f1(...) = f0(...)
def f2(...) = f1(...)
def f3(...) = f2(...)
def f4(...) = f3(...)
def f5(...) = f4(...)
p((f5(&:itself) rescue $!.class))
