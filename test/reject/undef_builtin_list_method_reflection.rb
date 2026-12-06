# method(:with) of a name that undef_method over a list of builtin classes removes raises NameError in CRuby
class Object; def with = :with; end
[Integer, NilClass].each { |k| k.undef_method(:with) }
p((1.method(:with) rescue :ne))
