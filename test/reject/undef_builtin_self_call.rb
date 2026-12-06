# an implicit-self call of a name an Integer undefs raises NameError in CRuby (NoMethodError with arguments)
class Object; def with = :with; end
[Integer, NilClass].each { |k| k.undef_method(:with) }
class Integer; def via = with; end
p((1.via rescue :ne))
