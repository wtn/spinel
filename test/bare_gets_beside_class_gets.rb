# A bare gets or readline reads the input beside a class with a gets of its
# own, where self has none.
class Source
  def gets = "own"
  def go = gets
end
class Plain
  FIRST = gets
  def go = gets
  def last = readline.chomp
  def each_line(n) = (1..n).map { gets }
  def self.go = gets
end
module Reader
  def read = gets
end
class Loud < Source
  include Reader
end
class Quiet
  include Reader
end
p Plain::FIRST, Plain.new.go, Plain.go, gets
p Source.new.go, Loud.new.read, Quiet.new.read
p Plain.new.each_line(2), Plain.new.last

# a subclass's own
class Base
  def go = gets
end
class Sub < Base
  def gets = 5
end
p Base.new.go, Sub.new.go

# an attribute, and a singleton method
class Attr
  attr_accessor :gets
  def go = gets
end
a = Attr.new
a.gets = "attribute"
p a.go
class Single
  def self.gets = "single"
  def self.go = gets
  def go = gets
end
p Single.go, Single.new.go

# at the end of the input
begin
  Plain.new.last
rescue EOFError => e
  p e.class
end
p Plain.new.go
