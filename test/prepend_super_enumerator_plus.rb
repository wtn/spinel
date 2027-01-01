# super in a prepended Enumerator#+ makes the chain of the builtin's.
module Count
  def +(other)
    $asked = $asked.to_i + 1
    super
  end
end
module Tens
  def +(other) = other.nil? ? self : super(other.map { |v| v * 10 })
end
class Enumerator
  prepend Count
  prepend Tens
end

def add(a, b) = a + b
e = [1, 2].each
p (e + [3]).to_a, (e + [3]).class, (e + (4..5)).map { |v| v + 1 }
p (e + [3] + [4]).to_a, (e + nil).to_a, (e + []).size
p add("ab".each_char, %w[c]).to_a, add(1, 2), add("a", "b")
x = [e, 5][ARGV.size]
p (x + [6]).to_a, (x + [7].each).first(3), ((1..).each + [0]).first(2)
p [e, [9]].inject { |a, b| a + b }.to_a, e.send(:+, [8]).to_a
p $asked
