# A class written as `class X < DelegateClass(Klass)` forwards Klass's
# methods to the object given to initialize, and its own methods reach the
# wrapped object's with super.
require "delegate"

class PartsList < DelegateClass(Array)
  attr_reader :parts

  def initialize(*args)
    @parts = Array.new(*args)
    super(@parts)
  end

  def attachments
    @parts.select { |part| part.start_with?("att") }
  end

  def first = "first: #{super}"
end

list = PartsList.new
list << "att1"
list.push("body")
p list.size
p list.attachments
p list.first
p list.map(&:upcase)
p list.select { |part| part.end_with?("y") }
p list.to_a
p list.is_a?(Delegator)
p list.is_a?(SimpleDelegator)
p list.respond_to?(:each)
p list == ["att1", "body"]
p list.__getobj__.equal?(list.parts)
list.__setobj__(["x"])
p list.size
p list.__getobj__

class Name < DelegateClass(String)
  def initialize(text)
    super(text)
  end

  def shout = upcase + "!"
end

name = Name.new("bob")
puts name.shout
puts name.length
p name.__getobj__
begin
  name.__setobj__(name)
rescue ArgumentError => e
  puts e.message
end

# the value of a constant, with a block that defines the class's own methods
class Pt
  def initialize(x) = @x = x
  def x = @x
  def twice = @x * 2
  def to_s = "Pt(#{@x})"
  def kw(a, k: 1) = [a, k]
end

PtWrap = DelegateClass(Pt)
pw = PtWrap.new(Pt.new(3))
p pw.x
p pw.kw(1, k: 2)
puts pw

class SizedList < DelegateClass(Array)
  def initialize(a) = super(a)
  def size = super + 1
  def last(n = 1) = super(n).to_s
end

sl = SizedList.new([1, 2])
p sl.size
p sl.last
