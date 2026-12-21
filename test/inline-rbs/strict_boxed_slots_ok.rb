# A String, Array and Hash slot that a program subclass value reaches is
# boxed; true calls, returns and writes of builtin and subclass values
# compile under --strict-rbs.
class Name < String; end
class Rows < Array; end
class Table < Hash; end

class Box
  attr_reader :g #: String

  def initialize
    @g = "x"
  end

  #: (String) -> String
  def echo(s) = s

  #: (Array[Integer]) -> Array[Integer]
  def rows(a) = a

  #: (Hash[String, Integer]) -> Hash[String, Integer]
  def table(h) = h

  #: (bool) -> String
  def pick(flag) = flag ? Name.new("n") : "s"

  def keep(v) = @g = v
end

b = Box.new
puts b.echo(Name.new("a"))
puts b.echo("b")
p b.rows(Rows.new([1]))
p b.rows([2])
p b.table(Table.new)
p b.table({ "k" => 1 })
puts b.pick(true)
puts b.pick(false)
puts b.keep(Name.new("z"))
puts b.keep("y")
puts b.g
