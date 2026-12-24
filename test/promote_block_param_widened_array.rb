# A block's parameter follows an Array of values that promote mode boxed,
# where the method takes the block as a Proc
class Bag
  def each_two(n)
    return to_enum(:each_two, n) unless block_given?
    yield [n, 3]
    :done
  end
  def called(n, &b) = b.call([n, 3])
  def indexed(n, &b) = b[[n, 3]]
  def matched(n, &b) = b === [n, 3]
  def handed(n, &b) = called(n, &b)
  def itself_to(n, &b) = [n, 3].then(&b)
end

b = Bag.new
p b.each_two(2).each { |x| p x }
b.each_two(2) { |x| p x.first, x.size }
b.each_two(1 << 70) { |x| p x.sum }
b.called(2) { |x| x << 9; p x }
b.indexed(2) { |x| x << 9; p x }
b.matched(2) { |x| x.push(4); p x }
b.handed(2) { |x| p x.map { |v| v + 1 } }
b.itself_to(2) { |x| p x + [1] }
def pairs(n) = [[n, 1], [2, 3]].then { |a, c| p a, c }
pairs(5)
