# Struct.new through a `class X < Struct` base, held in a local variable.
class Opts < Struct; end
x = Opts.new(:z)
p x.new(5).z
