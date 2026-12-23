# method_defined? and its kin asked of the singleton class of a class held in a variable
class Base
  def on_instance = 0
  def self.shown = 1
  def self.closed = 2
  private_class_method :closed
  def self.asks = singleton_class.method_defined?(:own)
  def self.asks_private = self.singleton_class.private_method_defined?(:closed)
end
class Child < Base; def self.own = 3; end
class Hides < Base; private_class_method :shown; end
class Other; end
module Extra; def extra = 4; end
class Extended; extend Extra; end
module Space; class Inner; def self.shown = 5; end; end

def shown?(k) = k.singleton_class.method_defined?(:shown)
def public_shown?(k) = k.singleton_class.public_method_defined?("shown")
def private_shown?(k) = k.singleton_class.private_method_defined?(:shown)
def own_shown?(k) = k.singleton_class.method_defined?(:shown, false)
def inherited_shown?(k) = k.singleton_class.method_defined?(:shown, true)
def closed?(k) = k.singleton_class.method_defined?(:closed)
def private_closed?(k) = k.singleton_class.private_method_defined?(:closed)
def on_instance?(k) = k.singleton_class.method_defined?(:on_instance)
def extra?(k) = k.singleton_class.method_defined?(:extra)
def own_extra?(k) = k.singleton_class.method_defined?(:extra, false)
def builtin?(k) = k.singleton_class.method_defined?(:new)

all = [Base, Child, Hides, Other]
p all.map { |k| shown?(k) }
p all.map { |k| public_shown?(k) }
p all.map { |k| private_shown?(k) }
p all.map { |k| own_shown?(k) }
p all.map { |k| inherited_shown?(k) }
p all.map { |k| closed?(k) }
p all.map { |k| private_closed?(k) }
p shown?(Base), private_closed?(Child), on_instance?(Base)
p extra?(Extended), own_extra?(Extended), extra?(Base)
p builtin?(Base), builtin?(String)
p all.map { |k| k.singleton_class.method_defined?(:shown) }

# self in a class method, a constant path, and the forms with a constant
p Base.asks, Child.asks, Base.asks_private, Child.asks_private
p Space::Inner.singleton_class.method_defined?(:shown), Space::Inner.singleton_class.private_method_defined?(:shown)
p Base.singleton_class.private_method_defined?(:closed), Child.singleton_class.method_defined?(:shown, false)

# a method made after the first question
def late?(k) = k.singleton_class.method_defined?(:late)
p late?(Other)
def Other.late = 6
p late?(Other), late?(Base)
