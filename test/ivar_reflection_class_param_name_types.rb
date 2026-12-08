# A computed ivar name on a Class value raises TypeError for a value that is
# neither a Symbol nor a String, and NameError for a String with a NUL byte,
# as CRuby does, before the name is looked up.
class A
  @a = 1
end

def get(k, n) = k.instance_variable_get(n)
def put(k, n, v) = k.instance_variable_set(n, v)

def t
  yield
rescue Exception => e
  puts e.class
end

t { get(A, nil) }
t { put(A, nil, 1) }
t { get(A, 1) }
t { put(A, "@a\0x", 2) }
t { get(A, "@a\0x") }
t { p put(A, "@a", 3) }
t { p get(A, "@a") }
t { p get(A, :@a) }
