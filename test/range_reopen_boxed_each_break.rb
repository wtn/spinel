# The value of a boxed receiver's each with a break in its block, where the
# program has its own Range#each and Enumerator#each: the break's, and where
# none is taken, what each answers.
class Range
  def each
    yield :range
    :range_done
  end
end

class Enumerator
  def each
    return self unless block_given?
    yield :enum
    :enum_done
  end
end

A = [(1..2), [4, 5].each, [4, 5].map, [6]]
A.each_index do |i|
  x = A[i]
  seen = []
  z = x.each { |v| seen << v; break :left if seen.size > 4 }
  p z, seen
  z = x.each { |v| break [v, :left] if v }
  p z
end
