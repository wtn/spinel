# A receiverless freeze that runs on a Class from a method or a block (here define_singleton_method) makes a computed
# instance_variable_set on a Class value refuse: the write would store into a frozen class where
# CRuby raises FrozenError.
class A
  @a = 1
  define_singleton_method(:lock) { freeze; nil }
end
def put(k, n, v) = k.instance_variable_set(n, v)
A.lock
put(A, :@a, 2)
