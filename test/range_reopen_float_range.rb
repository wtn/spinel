# A method the program defines in Range runs for a Range of Floats as for
# one of Integers (CRuby prints :foo).
class Range
  def foo = :foo
end
p (1..3).foo
p (1.0..2.0).foo
