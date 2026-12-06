# A receiverless freeze that runs on a Class from a method or a block (here class << self) makes a computed
# instance_variable_set on a Class value refuse: the write would store into a frozen class where
# CRuby raises FrozenError.
class A
  @a = 1
  class << self
    def lock; freeze; nil; end
  end
end
def put(k, n, v) = k.instance_variable_set(n, v)
A.lock
put(A, :@a, 2)
