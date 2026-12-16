# spinel: not-cruby -- a compile-time refusal
# A String slot that a String subclass value reaches is boxed, and keeps its
# declaration for --strict-rbs: an Integer passed to the parameter, answered
# by the return or assigned to the ivar is refused at compile time.
class Name < String; end

class Box
  attr_reader :g #: String

  def initialize
    @g = "x"
  end

  #: (String) -> String
  def echo(s) = s

  #: (bool) -> String
  def pick(flag) = flag ? Name.new("n") : 1

  def keep = @g = Name.new("k")

  def bad = @g = 3
end

b = Box.new
puts b.echo(Name.new("a"))
puts b.echo(1)
puts b.pick(true)
b.keep
b.bad
