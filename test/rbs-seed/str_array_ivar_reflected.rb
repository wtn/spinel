# spinel: rbs-seed-run
# An instance variable the signature declares Array[String], read by name
# through instance_variable_get: the declared slot stays a String Array.
# It was widened for the reflection, and the program was refused as
# contradicting its own signature at the assignment.
module ReflectedReader
  def items = @items
end
class ReflectedShelf
  extend ReflectedReader
  @items = ["a"]
  def initialize = @items = ["b"]
end
p ReflectedShelf.items
p ReflectedShelf.new.instance_variable_get(:@items)
