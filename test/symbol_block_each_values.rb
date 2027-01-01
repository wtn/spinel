# map and its kin hand a Symbol's block the values the program's each yields:
# the first takes the method, the others are its arguments.
class Item
  def rest(*x) = x
  def one(x) = [:one, x]
  def none = :none
end
class Bag
  include Enumerable
  def initialize(*x) = @x = x
  def each
    yield(*@x)
    self
  end
  def rests = map(&:rest)
  def sums = map(&:+)
end
class Mixed
  include Enumerable
  def each
    yield Item.new, 1
    yield Item.new
    self
  end
end
def try(name)
  puts "#{name}: #{yield.inspect}"
rescue StandardError => e
  puts "#{name}: #{e.class}: #{e.message}"
end

bag = Bag.new(Item.new, 1, 2)
ints = Bag.new(5, 2)
rest = :rest
try("map") { bag.map(&:rest) }
try("held") { bag.map(&rest) }
try("self") { [bag.rests, ints.sums] }
try("none") { bag.map(&:none) }
try("one") { Bag.new(Item.new, 1).map(&:one) }
try("mixed") { Mixed.new.map(&:rest) }
try("empty") { Bag.new.map(&:to_s) }
try("plus") { ints.map(&:+) }
try("inspect") { ints.map(&:inspect) }
try("flat_map") { bag.flat_map(&:rest) }
try("filter_map") { bag.filter_map(&:rest) }
try("count") { ints.count(&:odd?) }
try("any?") { ints.any?(&:<) }
try("find_index") { ints.find_index(&:odd?) }
# these hand their block the Array of the values
try("select") { ints.select(&:first) }
try("sort_by") { ints.sort_by(&:size) }
try("group_by") { ints.group_by(&:last) }
