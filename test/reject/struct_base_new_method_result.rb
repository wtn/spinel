# Struct.new through a `class X < Struct` base, answered by a method.
class Opts < Struct; end
def mk = Opts.new(:z, :w)
k = mk
p k.new(1, 2).to_a
