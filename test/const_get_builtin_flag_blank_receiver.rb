# A const_get on a class reads Object's builtin constants last, whether the
# inherit flag is a run-time value, the receiver is a variable, or the class
# is below BasicObject (which sees BasicObject alone).

class Model
  def self.g(k, i) = const_get(k, i)
end

class Blank < BasicObject
  def self.g(k) = const_get(k)
end

class Plain; end

p Model.g(:String, true)
p((Model.g(:String, false) rescue $!.class))
p Model.g("Comparable", true)

n = ARGV.size > 5 ? :Missing : :String
{a: Blank, b: Plain}.each_value { |k| p((k.const_get(n) rescue $!.message)) }
[Plain, Blank].each { |k| p((k.const_get(n) rescue $!.class)) }

m = ARGV.size > 5 ? :Missing : :BasicObject
p Blank.const_get(:BasicObject)
p Blank.const_get(m)
p Blank.g(:BasicObject)
p((Blank.g(:String) rescue $!.class))

class Sub < Plain; end
[Plain.singleton_class, Blank.singleton_class, Sub.singleton_class].each { |k| p k.const_get(n) }
k = ARGV.size > 5 ? Plain : Plain.singleton_class
p k.const_get(n)
