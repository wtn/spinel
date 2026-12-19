# A call with a block, by an alias, of a reopened Object's yielding method: refused (CRuby prints [1, 2]).
class Object
  def tap2
    yield self
    self
  end
  alias tap3 tap2
end
p [1].tap3 { |x| x.push(2) }
