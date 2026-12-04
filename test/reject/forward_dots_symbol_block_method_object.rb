# A Symbol's block given through a Method object of the forwarder is
# refused as a direct call of it is: `method(:outer).call(&:itself)` passes
# the block on as `outer(&:itself)` does, and the block the load phase makes
# of it takes the first yielded value alone (CRuby raises ArgumentError).
def inner(...) = [5, 6].each_with_index(...)
def outer(...) = inner(...)
p((method(:outer).call(&:itself) rescue $!.class))
