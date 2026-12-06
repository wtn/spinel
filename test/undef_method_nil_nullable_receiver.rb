# nil in a receiver slot of one class, where NilClass undefs an Object method: nil raises, the class's value runs Object's.
class Object; def with(**) = :with; end
[NilClass, TrueClass, FalseClass, Integer, Float, Symbol].each do |klass|
  klass.undef_method(:with)
end
def t
  p yield
rescue NoMethodError => e
  puts "NME #{e.message}"
end
class U; end
c = rand < 2 ? nil : U.new
t { c.with }
d = rand > 2 ? nil : U.new
t { d.with }
class W2; def initialize = (@u = nil); def set = (@u = U.new); def go = @u.with; end
w = W2.new
t { w.go }
w.set
t { w.go }
def mm(x = nil) = x.with
t { mm }
t { mm(U.new) }
s = nil
s = "s" if rand > 2
t { s.with }
s = "s" if rand < 2
t { s.with }
