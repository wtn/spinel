# A method that both a later `class Class` and a later `class Module` define, called on a class before them.
class C; end
class D < C; end
module Mo; end
class Own < C; def self.zork = :own; end
class Any < C; def self.method_missing(n, *a) = [:mm, n, *a]; def self.respond_to_missing?(*) = true; end

def call0(k) = k.zork
def call1(k) = k.quux(1)

def show0(k)
  p call0(k)
rescue NoMethodError => e
  puts e.message
end
def show1(k)
  p call1(k)
rescue NoMethodError => e
  puts e.message
end

show0(D)
show0(Own)
show0(Any)
show1(D)
begin; p Mo.zork; rescue NoMethodError => e; puts e.message; end

class Class
  def zork = "class"
end
show0(D)
class Module
  def zork = 0
  def quux(x) = [:module, x]
end
show0(D)
show1(D)
class Class
  def quux(x) = [:class, super]
end
[C, D, Own, Any].each { |k| show0(k) }
show1(D)
p Mo.zork
