# A module's gets, readline or readlines def calls Kernel's by super where the class that includes it has none above.
module Lines
  def gets(*a) = super
  def readline(*a) = super
  def readlines = super
end
class Plain
  include Lines
  def take = gets
  def one = readline
  def rest = readlines
end
class Loud
  include Lines
  def gets(*a) = super.upcase
  def take = gets
end
class Base
end
class Below < Base
  include Lines
  def take = gets&.chomp
end
class Other
  def gets(*) = "other"
end
p Plain.new.take, Loud.new.take, Below.new.take, Plain.new.one, Other.new.gets
p Plain.new.rest
p Plain.new.take
