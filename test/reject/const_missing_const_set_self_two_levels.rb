# const_set on self in a hook, with one name read through a class and its
# subclass: CRuby finds Base::Top from Kid once it is set, which spinel
# cannot tell at compile time, so the const_set is refused.
class Base
  def self.const_missing(name) = const_set(name, "#{self} #{name}")
end
class Kid < Base; end
p Base::Top, Kid::Top
