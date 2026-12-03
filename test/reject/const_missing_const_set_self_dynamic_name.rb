# const_set on self in a hook of a class with subclasses, and a call that
# passes the hook a name known only at run time: self in that call may be
# a class the name is not read in, so the const_set is refused.
class Base
  def self.const_missing(n) = const_set(n, "#{self} #{n}")
  def self.fill(n) = const_missing(n)
end
class Left < Base; end
class Right < Base; end
p Base.fill(:Entry)
p Left::Entry, Right::Entry
