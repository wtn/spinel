module Enumerable
  def pairs
    return to_enum(:pairs) unless block_given?
    each { |e| yield [e, e] }
  end
end

module Enumerable
  def scaled(n = 2)
    return to_enum(:scaled, n) unless block_given?
    each { |x| yield x * n }
  end
end

class Bag
  include Enumerable
  def each
    yield 1
    yield 2
  end
end

p [3].to_enum(:pairs).to_a
p [3, 4].to_enum(:pairs).map { |a, b| a + b }
e = [5].to_enum(:pairs)
p e.next
p [1, 2].pairs.to_a
p Bag.new.to_enum(:pairs).to_a
p Bag.new.pairs.to_a
p [1, 2].to_enum(:scaled, 3).to_a
p [1, 2].to_enum(:scaled).to_a
