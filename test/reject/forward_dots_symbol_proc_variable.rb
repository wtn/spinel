# A Symbol's Proc held in a variable and passed with `&` reaches a `...`
# forwarder into a builtin as the one-value block the load phase makes, so
# the forward is refused (CRuby raises ArgumentError).
def inner(...) = [5, 6].each_with_index(...)
def outer(...) = inner(...)
def blk_of(&b) = b
sb = blk_of(&:itself)
p((outer(&sb) rescue $!.class))
