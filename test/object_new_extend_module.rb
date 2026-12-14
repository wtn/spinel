# `extend` on an object made by Object.new: the module's methods and
# instance variables are the object's, another Object.new has none, and
# Enumerable with the program's own methods can be extended too.
module Enumerable
  def twice = map { |x| x * 2 }
end

module Greeter
  def hi = [:hi, @v]
  def set(v) = @v = v
  def to_s = "greeter"
end

module Tagged
  extend self
  def self.included(base) = puts("included")
  def tag = :tag
end

o = Object.new
p o.respond_to?(:hi)
o.extend(Greeter)
o.set(3)
p o.hi, o.is_a?(Greeter), o.class, o.respond_to?(:hi), "#{o}"
p Object.new.is_a?(Greeter), Object.new.respond_to?(:hi)

t = Object.new
t.extend(Tagged, Greeter)
p t.tag, Tagged.tag, t.hi, t.is_a?(Tagged)

r = Object.new
r.extend(Enumerable)
p r.is_a?(Enumerable), Object.new.is_a?(Enumerable)
begin
  r.twice
rescue NoMethodError => e
  puts "#{e.class} #{e.name}"
end

class Holder
  def blk = yield

  def in_method
    object = Object.new
    object.extend(Greeter)
    object.hi
  end

  def in_block
    object = Object.new
    blk do
      object.extend(Enumerable)
    end
    object.is_a?(Enumerable)
  end
end
p Holder.new.in_method, Holder.new.in_block
