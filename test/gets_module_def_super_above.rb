# A module's gets def reaches by super the gets of the superclass of the class that includes it.
class Source
  def gets(*) = "source"
end
module Trim
  def gets(*a) = super
end
class Reader < Source
  include Trim
  def take = gets
end
p Reader.new.take
