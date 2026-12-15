module Gone
  def hi = :gone
  undef hi
end
class L
  extend Gone
  def self.method_missing(n, *a) = [:hook, n]
end
p L.hi
class Base
  def self.method_missing(n, *a) = [:inherited, n]
end
class Sub < Base
  extend Gone
end
p Sub.hi
class N
  extend Gone
end
begin
  N.hi
rescue NoMethodError => e
  puts e.message
end

class Inst
  def foo = :foo
  undef foo
  def method_missing(n, *a) = [:imm, n]
end
p Inst.new.foo
class InstB
  def method_missing(n, *a) = [:immb, n]
end
class InstC < InstB
  def bar = :bar
  undef bar
end
p InstC.new.bar
class Plain
  def baz = :baz
  undef baz
end
begin
  Plain.new.baz
rescue NoMethodError => e
  puts e.message
end
class Str < String
  undef upcase
  def method_missing(n, *a) = [:str, n]
end
p Str.new("a").upcase
