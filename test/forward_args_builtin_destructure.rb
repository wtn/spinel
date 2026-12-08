# A `...` forwarder into a builtin of its own name, with a destructuring
# leading parameter, hands the builtin what follows the destructured
# `(x, y)`, as passed.
class Box
  def first((x, y), ...) = [1, 2, 3].first(...)
end
p Box.new.first([0, 0], 2)
