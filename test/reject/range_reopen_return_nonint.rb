# A block that returns from its method, given to a method the program defines
# in Range on a Range of Floats, Times or objects, has no form there: refused.
class Range
  def ends
    yield self.begin
    yield self.end
    :done
  end
end

def g = (1.0..2.0).ends { |v| return v }
p g
