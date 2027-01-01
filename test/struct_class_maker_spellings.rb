# A call that makes a class is found in its other spellings: with &., by send, through a second constant, and as a
# bare new in a class method of a class under Struct.
x = Struct&.new(:z)
p x.new(1)
X = Struct&.new(:z) { def twice = z * 2 }
p X.new(2).twice
p ::Struct&.new(:z).new(3).z
Coord = Data&.define(:z)
p Coord.new(z: 4)

class K < Struct
  def self.make = new(:z)
  def self.pair
    return new(:a, :b) if self == K
    nil
  end
  def self.listed = [1].map { new(:q) }.first
  def first_member = self[0]
end
Made = K.make
p Made.new(5), Made.superclass, K.make.new(6).first_member
p K.pair.new(1, 2).to_a, K.listed.new(7)

# self is a class below K, whose new makes an instance
p Made.make, Made.make.z.size
one = Made.new("s")
p one.z, Made.make.z

J = K
p J.new(:z).new(8).first_member, J&.new(:z).new(9).z
p K.send(:new, :z).new(10), K.__send__("new", :y).new(11), K.public_send(:new, :w, :v).new(1, 2)
y = K&.new(:z)
p y.new(12), y.superclass

class Plain
  def self.make = new(3)
  def initialize(a) = @a = a
  attr_reader :a
end
class Below < Plain; end
Other = Plain
p Other.new(1).a, Plain&.new(2).a, Plain.send(:new, 4).a

# a constant that holds a class read from a list
Last = [Plain, Below].last
p Last.new("s").a, Last.make.a, Last.make.class

# a constant written in another way than by `X = ` holds the class too
module Nest; end
T1, T2 = K.make, 1
T3 ||= K.make
Nest::T4 = K.make
Object.const_set(:T5, K.make)
p T1.make.z, T3.make.z, Nest::T4.make.z, T5.make.z
