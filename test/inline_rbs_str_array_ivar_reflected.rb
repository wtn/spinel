# An instance variable declared Array[String] that the program also reads
# or writes by name through instance_variable_get and instance_variable_set.
class Shelf
  # @rbs @items: Array[String]

  def initialize = @items = ["b"]
  def items = @items
  def add(s) = @items << s
end

class Crate
  # @rbs @tags: Array[String]

  @tags = ["class"]
  def self.tags = @tags
  def initialize = @tags = ["inst"]
  def tags = @tags
end

s = Shelf.new
p s.items, s.instance_variable_get(:@items)
s.add("c")
p s.instance_variable_get(:@items)
s.instance_variable_set(:@items, ["z"])
p s.items
s.add("y")
p s.items, s.items.map(&:upcase)

p Crate.tags, Crate.new.tags
p Crate.new.instance_variable_get(:@tags)
p Crate.instance_variable_get(:@tags)
