# A constant read that finds nothing calls const_missing on the class or
# module the lookup ran in, with the name as a Symbol. A `super` in the hook
# is Module#const_missing, which raises NameError.
module Net
  class PDU
    def kind = "pdu"
  end
  def self.const_missing(name)
    case name.to_s
    when "LdapPdu"
      puts "Net::#{name} is deprecated"
      Net::PDU
    else
      super
    end
  end
end

p Net::LdapPdu
p Net::LdapPdu.new.kind
begin
  Net::Nope
rescue NameError => e
  p [e.message, e.name, e.receiver]
end
p defined?(Net::Nope)
p defined?((Net::Nope))
p defined?(Net::LdapPdu.new)
p defined?(Net::LdapPdu.new.kind)
p defined?(String(Net::LdapPdu))
p defined?(Net::PDU.new.equal?(Net::LdapPdu))
p defined?(Net::PDU)

# A subclass reads through the superclass's hook, with itself as self.
class Base
  def self.const_missing(name) = "#{self}/#{name}"
end
class Kid < Base
  def self.own = OWN
  def inst = INST
  BODY = FROM_BODY
end
p Base::A
p Kid::B
p Kid.own
p Kid.new.inst
p Kid::BODY

# A hook defined in the singleton class, with super(name).
class Table
  X = 1
  class << self
    def const_missing(name)
      return name.to_s.downcase.to_sym if name.to_s.start_with?("K")
      super(name)
    end
  end
end
p Table::X
p Table::KEY
begin
  Table::Other
rescue NameError => e
  p [e.message, e.name, e.receiver]
end

# A module with no hook raises as before, beside the ones above.
module Plain; end
begin
  Plain::Nope
rescue NameError => e
  p [e.message, e.name]
end

# A hook from an extended module.
module Auto
  def const_missing(name) = "auto #{self} #{name}"
end
class Loader
  extend Auto
  def self.pick = Inner
end
p Loader::Outer
p Loader.pick

# A bare read calls the hook of its own class, beside another class of the
# same last name: a nested one, and one in a module.
class Twin
  def self.const_missing(name) = "outer #{name}"
  class Twin
    def self.const_missing(name) = "inner #{name}"
    def self.go = Missing
    def inst = Missing
  end
  def self.go = Missing
end
module NS
  class Twin
    def self.const_missing(name) = "ns #{name}"
    def self.go = Missing
    BODY = InBody
  end
end
p Twin.go
p Twin::Twin.go
p Twin::Twin.new.inst
p NS::Twin.go
p NS::Twin::BODY
p NS::Twin::Gone

# An inherited hook that yields, with a String for super: the NameError has
# the receiving class and the name as passed.
class Yielder
  def self.const_missing(name)
    yield name if block_given?
    super(name.to_s)
  end
end
class Sub < Yielder; end
begin
  Sub::Gone
rescue NameError => e
  p [e.message, e.name, e.receiver]
end
begin
  Yielder.const_missing(:Direct) { |n| puts "block #{n}" }
rescue NameError => e
  p [e.message, e.name]
end

# A read that runs before the hook's def raises NameError.
module Early; end
begin
  Early::Gone
rescue NameError => e
  p [e.class, e.message]
end
module Early
  def self.const_missing(name) = "late #{name}"
end
p Early::Gone
class Order
  FIRST = (Before rescue "raised")
  def self.const_missing(name) = "hook #{name}"
  SECOND = After
end
p Order::FIRST, Order::SECOND
