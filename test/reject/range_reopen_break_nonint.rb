# A block that breaks, given to a method the program defines in Range, on a
# Range that is not an Integer Range, is refused: such a call has no home
# for the break (an Integer Range's does).
class Range
  def give
    yield
    7
  end
end
p (1..2).give { break :done }
x = (1.0..2.0).give { break :done }
p x
