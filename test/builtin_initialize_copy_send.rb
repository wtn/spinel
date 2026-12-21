# initialize_copy of Array, Hash and String, reached by send, __send__ and bind_call, replaces the contents
a = [3]
a.send(:initialize_copy, [1, 2])
p a
a.__send__(:initialize_copy, [9])
p a
Array.instance_method(:initialize_copy).bind_call(a, [4, 5])
p a

h = {z: 1}
h.send(:initialize_copy, {a: 2})
p h
Hash.instance_method(:initialize_copy).bind_call(h, {b: 3})
p h

s = +"xy"
s.send(:initialize_copy, "abc")
p s
String.instance_method(:initialize_copy).bind_call(s, "q")
p s

# the receiver as the argument leaves the contents
a = [1, 2]
a.send(:initialize_copy, a)
p a
a.replace(a)
p a
