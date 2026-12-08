require "date"
class Bag
  def map
    r = []
    [1].each { |x| r.push(yield(x)) }
    r
  end
  def select
    r = []
    [1].each { |x| r.push(x) if yield(x) }
    r
  end
  def count
    7
  end
  def each_with_index
    yield 1, 0
  end
end
d = Date.new(2000, 1, 31)
dr = (d...d + 3)
de = (d..d + 4)
p dr.map { |x| x.day }
p dr.collect { |x| x.day }
p de.select { |x| x.day > 1 }.size
p dr.count { |x| x.day > 1 }
p dr.map.class
p dr.each_with_index.map { |x, i| i }
dr.each_with_index { |x, i| print i, x.day, " " }
puts
p dr.reject { |x| x.day > 1 }.size
p dr.find { |x| x.day == 1 }.day
p dr.sum { |x| x.day }
p dr.min_by { |x| x.day }.day
p dr.sort_by { |x| -x.day }.map(&:day)
p dr.group_by { |x| x.day.odd? }.keys
p dr.all? { |x| x.day > 0 }
p dr.any? { |x| x.day > 31 }
p dr.none? { |x| x.day > 31 }
p dr.each_slice(2).map(&:size)
p dr.flat_map { |x| [x.day, x.day] }
p dr.partition { |x| x.day > 1 }.map(&:size)
p dr.take_while { |x| x.day > 1 }.size
p dr.each_with_object([]) { |x, a| a << x.day }
p dr.reduce(0) { |a, x| a + x.day }
p dr.zip(dr).size
p dr.filter_map { |x| x.day if x.day > 1 }
p Bag.new.map { |x| x + 1 }
p Bag.new.select { |x| x > 0 }
p Bag.new.count
