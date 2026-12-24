# a yielding method of a reopened Range that hands its block an Array: the block reads it, and writes to it
class Range
  def items
    yield [first, last]
  end
end
(1..3).items { |a| p a }
(1..3).items { |a| a << :q; p a }
