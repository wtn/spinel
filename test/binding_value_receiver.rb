# Kernel#binding kept as a value: a Binding whose #receiver is the self it
# was made in, in a lambda's instance_eval block, at the top level, in a
# method, and in an instance method.
BUILD = ->(builder) { builder.instance_eval { binding } }

class Builder
  def initialize(n) = @n = n
  def n = @n
end

b = BUILD.call(Builder.new(3))
p b.class
p b.receiver.class
p b.receiver.n

top = binding
p top.receiver

def made_in_method = binding
p made_in_method.receiver

class Keeper
  def get = binding
  def to_s = "keeper"
end
p Keeper.new.get.receiver.to_s
p [binding, 1][0].receiver
