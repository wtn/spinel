# A freeze whose receiver may be a Class (a parameter of no settled type)
# makes a computed instance_variable_set on a Class value refuse: the write
# would store into a frozen class where CRuby raises FrozenError.
class A
  @a = 1
end

def put(k, n, v) = k.instance_variable_set(n, v)
def fr(o) = o.freeze

fr(A)
fr("x")
begin
  put(A, :@a, 2)
rescue FrozenError
  puts "FrozenError"
end
