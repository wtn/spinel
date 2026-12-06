# `...` into a lambda's call, beside an unrelated `alias call original`: the call is the builtin's and keeps its positional argument
class Other
  def original(k: 0) = k
  alias call original
end
def invoke(...) = (->(x) { x }).call(...)
p invoke(7)
