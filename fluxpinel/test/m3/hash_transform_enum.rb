# transform_keys, transform_keys!, transform_values and transform_values!
# with no block answer an Enumerator; each { } on it runs the method.
h = {a: 1, b: 2}
p h.transform_keys.class, h.transform_keys!.class, h.transform_values.class, h.transform_values!.class
p h.transform_keys, h.transform_keys!, h.transform_values, h.transform_values!
p h.transform_keys.size, h.transform_keys.to_a, h.transform_values.to_a
e = h.transform_keys
p e.each { |k| k.to_s }, h
e = h.transform_values
p e.each { |v| v * 10 }, h
m = {a: 1, b: 2}
p m.transform_keys!.each { |k| k.to_s }, m
p m.transform_values!.each { |v| v + 1 }, m
p({a: 1}.transform_keys(&:to_s))
p({a: 1, b: 2}.transform_keys.with_index { |k, i| "#{k}#{i}" })
p({a: 1, b: 2}.transform_keys.with_index(5) { |k, i| i })
p({a: 1, b: 2}.transform_values.each_with_index { |v, i| v + i })
p({a: 1, b: 2}.transform_values.with_object(:m) { |v, m| v })
