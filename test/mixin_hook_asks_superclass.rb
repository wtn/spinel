# A hook asks about the class, and the superclass gets the module from a file its body requires: a module that the
# subclass's include brings along stays where the superclass has it.
module Asks
  def self.included(base) = base.include?(Asks)
  def who = [:asks, (defined?(super) ? super : :end)]
end
module Inner
  include Asks
  def who = [:inner, (defined?(super) ? super : :end)]
end
module Outer
  prepend Inner
  def who = [:outer, (defined?(super) ? super : :end)]
end
class Base
  def self.inherited(sub) = (super; p sub.include?(Asks))
  require_relative "mixin_hook_asks_superclass_lib/reopen"
  include Inner
end
class Sub < Base
  include Outer
  include Asks
end
p Sub.new.who, Base.new.who
