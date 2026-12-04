# A Symbol's block given through `send` with the outer forwarder's name is
# refused as a direct call of it is: the block the load phase makes of it
# takes the first yielded value alone.
def i(...) = [5, 6].each_with_index(...)
def outer(...) = i(...)
p((send(:outer, &:itself) rescue $!.class))
