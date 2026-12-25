# A program's Time#== that names its block parameter compares Times in
# containers too, with no block passed.
class Time
  def ==(o, &block)
    puts "block" if block
    o.is_a?(Time)
  end
end
a, b = Time.at(1), Time.at(2)
p a == b
p [a] == [b], [a, 1] == [b, 1], [a].include?(b), { k: a } == { k: b }
p [a] == [3], [a].index(b)
