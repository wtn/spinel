# respond_to? on a class held in a variable, and on self in a class method that a subclass inherits, is answered by the
# class it runs on, with the visibility and the methods that class has when the question runs.
class Base
  def self.label = "base"
  def self.shown = 1
  def self.asks_own = respond_to?(:own)
  def self.asks_self = self.respond_to?(:own, true)
  def self.asks_block = [1].map { respond_to?(:own) }
  def self.asks_late = respond_to?(:late)
end
class Hides < Base; private_class_method :label; end
class HidesInBody < Base
  class << self
    private :label
    protected def shown = 2
  end
end
class OwnPrivate < Base; private_class_method def self.label = "own"; end
class Below < Hides; end
class Shows < Hides; public_class_method :label; end

def label?(k) = k.respond_to?(:label)
def any_label?(k) = k.respond_to?(:label, true)
def shown?(k) = k.respond_to?(:shown)
all = [Base, Hides, HidesInBody, OwnPrivate, Below, Shows]
p all.map { |k| label?(k) }
p label?(Base), label?(Hides), label?(Shows)
p all.map { |k| any_label?(k) }
p all.map { |k| shown?(k) }

# self in a class method: the class the call is on
class Owner < Base; def self.own = 1; end
class Closed < Base; private_class_method def self.own = 1; end
class UnderOwner < Owner; end
family = [Base, Owner, Closed, UnderOwner]
p family.map { |k| k.asks_own }
p family.map { |k| k.asks_self }
p family.map { |k| k.asks_block }
p Base.asks_own, Owner.asks_own, Closed.asks_own

p Base.asks_late, Owner.asks_late
def Owner.late = 1
p Base.asks_late, Owner.asks_late, UnderOwner.asks_late

# two defs of one method, both after the first question
class Twice; end
class UnderTwice < Twice; end
def twice?(k) = k.respond_to?(:twice)
p twice?(Twice), twice?(UnderTwice)
class Twice; def self.twice = 1; end
p twice?(Twice), twice?(UnderTwice)
class Twice; def self.twice = 2; end
p twice?(Twice), twice?(UnderTwice)

# an accessor that never ran, ahead of a private method
class Reader; def self.item = 1; end
class Skips < Reader
  if ARGV.size > 5
    class << self; attr_reader :item; end
  end
end
class Skips; private_class_method def self.item = 2; end
class UnderSkips < Skips; end
def item?(k) = k.respond_to?(:item)
def item(k) = k.item
p item?(Reader), item?(Skips), item?(UnderSkips)
p item(Reader)
begin
  item(Skips)
rescue NoMethodError => e
  puts e.message
end
