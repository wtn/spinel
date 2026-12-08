# A subclass of Hash, Array or String is dumped under Psych's tag:
# !ruby/hash:Name, !ruby/array:Name, !ruby/string:Name, and
# !ruby/hash-with-ivars:Name for a Hash subclass with instance variables.
# safe_dump raises DisallowedClass for a class it was not given.
require "yaml"
class K < Hash
  def initialize(*)
    @foo = :sym
    @none = nil
    @h = { "a" => [1.5, true] }
    super
  end
end
class Plain < Hash
  def initialize(*)
    @foo = "bar"
    super
  end
end
class P < Hash
end
class A < Array
end
class S < String
end
module M
  class Deep < Hash
  end
end
def show(o)
  puts o.to_yaml
  puts "=="
end
def try
  yield
rescue Exception => e
  puts "#{e.class}: #{e.message}"
  puts "=="
end
show({ "v" => K.new })
show({ "v" => { "w" => [K.new, { "x" => A.new([P.new, S.new("y")]) }] } })
k = K.new
k[1] = S.new("<<")
k[nil] = A.new
show k
show [S.new("y"), S.new("a: b"), S.new(" lead"), S.new("true"), S.new("multi\nline"), S.new("- x"), S.new(":s")]
show({ "s" => S.new("multi\nline\n"), "t" => S.new("") })
d = M::Deep.new
d["q"] = 1
show d
show [[A.new([A.new([1])])]]
puts YAML.dump(P.new)
puts Psych.dump(A.new([1]))
try { puts Psych.safe_dump(P.new) }
try { puts Psych.safe_dump(A.new) }
try { puts Psych.safe_dump(S.new("x")) }
try { puts Psych.safe_dump({ "a" => P.new }, permitted_classes: [P]) }
try { puts Psych.safe_dump(K.new, permitted_classes: [K, Symbol]) }

# the shapes of Active Support's HashWithIndifferentAccess test
pl = Plain.new
show pl
pl["a"] = 1
pl[:b] = [1, 2]
show pl
q = P.new
show q
q["a"] = { "z" => 1 }
show q
show A.new
show A.new([1, [2], "x"])
show S.new("x")
show S.new("")
show S.new("123")
show({ "k" => q, "a" => A.new([1]), "s" => S.new("v"), "e" => P.new, "ea" => A.new })
show [q, A.new([1]), S.new("v"), P.new, A.new, pl]
show({ S.new("key") => 1 })

