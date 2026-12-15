# A reopened Symbol's own length, size, empty? and name, called on a
# receiver of more than one type: the program's method runs for a Symbol,
# and the builtin's for a String.
class Symbol
  def length = 99
  def size = 98
  def empty? = :e
  def name = "N"
end

class Foo
  def name = "F"
end

k = ARGV.size
s = [:ab, "a"][k]
p s.length, s.size, s.empty?, s.name
t = ["ab", :a][k]
p t.length, t.size, t.empty?
u = [:cd, Foo.new][k]
p u.name
p :ab.length, :ab.name
