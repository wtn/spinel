# The name argument of const_get, const_set, const_defined? and const_source_location takes an object's to_str
class N; def to_str = "String"; end
class M; def to_str = "Foo"; end
class Bad; def to_str = 3; end
module Foo; end
class K; end
def t
  yield
rescue Exception => e
  puts "#{e.class}: #{e.message.sub(/0x\h+/, "0xX")}"
end
t { p Object.const_get(N.new) }
t { p Object.const_get(M.new) }
t { p Object.const_defined?(N.new) }
t { p Object.const_defined?(M.new) }
t { p Object.const_defined?(Bad.new) }
t { p Object.const_get(Bad.new) }
t { p Object.const_get("Foo") }
t { p Object.const_get(:Foo) }
t { p Object.const_get(3) }
t { p Object.const_get(nil) }
t { p Object.const_get(Object.new) }
t { p Object.const_defined?(3) }
t { p Object.const_defined?(nil) }
t { p Object.const_defined?(Object.new) }
t { p Object.const_set(3, 1) }
t { p Object.const_set(nil, 1) }
t { p Object.const_set(Object.new, 1) }
t { p K.const_set(M.new, 5); p K::Foo }
t { p K.const_source_location(M.new).last }
t { p K.const_source_location(3) }
t { p K.const_source_location(Object.new) }
t { p Object.const_source_location(N.new) }
