# super inside a class method respond_to? is Kernel#respond_to? for the class
class Base
  def self.one = 1
  def self.hidden = 2
  private_class_method :hidden
  def self.respond_to?(name, all = false) = name == :base || super
end

class Below < Base
  def self.two = 2
end

class Again < Base
  def self.respond_to?(name, all = false) = name == :again || super
end

NAMES = [:base, :again, :one, :two, :hidden, :new, :absent]
def row(k) = NAMES.map { |n| k.respond_to?(n) }
[Base, Below, Again].each { |k| p row(k) }
p row(Base), Base.respond_to?(:hidden, true), Below.respond_to?(:hidden, true), Below.respond_to?("two")
p Base.respond_to?(:base), Base.respond_to?(:one), Base.respond_to?(:absent), Again.respond_to?(:base)

# the arguments written out, changed, or gathered
class Explicit
  def self.one = 1
  def self.respond_to?(name, all = false) = super(name.to_s.downcase, all)
end
class Rest
  def self.one = 1
  def self.respond_to?(*args) = super
end
class Lead
  def self.one = 1
  def self.respond_to?(name, *rest) = name == :lead || super(name, *rest)
end
p Explicit.respond_to?(:ONE), Explicit.respond_to?(:TWO, true)
p Rest.respond_to?(:one), Rest.respond_to?(:two), Rest.respond_to?(:one, true)
p Lead.respond_to?(:lead), Lead.respond_to?(:one), Lead.respond_to?(:two, false)

# in a block, with the value used, and a count Kernel's does not take
class Used
  def self.one = 1
  def self.respond_to?(name, all = false)
    [name].each { |n| return super(n, all) ? :yes : :no }
  end
end
class Counts
  def self.respond_to?(name, all = false) = super()
end
p Used.respond_to?(:one), Used.respond_to?(:two)
begin
  Counts.respond_to?(:one)
rescue ArgumentError => e
  puts e.message
end

# a module's own, and one an extended module gives
module Own
  def self.one = 1
  def self.respond_to?(name, all = false) = super
end
module Given
  def respond_to?(name, all = false) = name == :given || super
end
class Taker
  extend Given
  def self.one = 1
end
p Own.respond_to?(:one), Own.respond_to?(:new), Taker.respond_to?(:given), Taker.respond_to?(:one), Taker.respond_to?(:two)

# the class's respond_to_missing? is asked next, a subclass's own ahead of it
class Hook
  def self.one = 1
  def self.respond_to?(name, all = false) = super
  def self.respond_to_missing?(name, all) = name == :hook || (all && name == :closed)
end
class HookBelow < Hook
  def self.respond_to_missing?(name, all) = name == :below || super
end
p Hook.respond_to?(:one), Hook.respond_to?(:hook), Hook.respond_to?(:closed), Hook.respond_to?(:closed, true), Hook.respond_to?(:below)
p HookBelow.respond_to?(:one), HookBelow.respond_to?(:hook), HookBelow.respond_to?(:below), HookBelow.respond_to?(:absent)
class Late < Base
  def self.respond_to_missing?(name, all) = name == :late
end
p Late.respond_to?(:late), Late.respond_to?(:base), Late.respond_to?(:one), Base.respond_to?(:late)

# the instance form
class Item
  def one = 1
  def respond_to?(name, all = false) = super
end
p Item.new.respond_to?(:one), Item.new.respond_to?(:two)
