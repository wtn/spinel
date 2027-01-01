# a base under Struct whose own methods use super or an instance variable, with
# a class method that would make a class and is never called

class Base < Struct
  def initialize(*a) = super
  def to_s = super
  def self.make = new(:z)
  def self.label = "base"
end
p Base.label
p((Base.nothing rescue $!.class))

class Held < Struct
  attr_accessor :q
  LIMIT = 4
  def held = @held
  def self.make = new(:z)
end
p Held::LIMIT
