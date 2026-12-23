# A class body's call of an alias that a reopening of Object makes.
class Object
  def note(name) = p(name)
  alias onote note
end

class C
  onote :a
end
