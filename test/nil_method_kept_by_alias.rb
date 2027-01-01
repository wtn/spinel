# nil runs its own method of an alias's name where the receiver's class has the same alias of a method defined again.
def pick(x) = x.deux { |y| y }
def plain(x) = x.zwei
class Integer
  def two(&b) = b&.call(3)
  alias deux two
end
class Own
  def two(&b) = b&.call(5)
  alias deux two
  def zwo = 6
  alias_method :zwei, :zwo
end
class NilClass
  def two(&b) = b&.call("nil")
  alias deux two
  def zwo = :none
  alias_method :zwei, :zwo
end
class Integer
  def two = 9
end
class Own
  def two = 9
  def zwo = 9
end
p pick(1), pick(nil)
p plain(Own.new), plain(nil)

def own(x) = x.deux { |y| y }
p own(Own.new), own(nil)

# the block's parameter is a String for the class's method and a number for nil's
class Own
  def each_twice = yield(nil).to_s + yield("o").to_s
  alias each_two each_twice
end
class NilClass
  def each_twice = [yield(2), yield(2.5)]
  alias each_two each_twice
  def one = yield(7)
end
class Oth
  def one = yield(nil).to_s
end
class Own
  def each_twice = 9
end
def twice(x) = x.each_two { |y| y }
p twice(Own.new), twice(nil)
def one(x) = x.one { |y| y }
p one(Oth.new), one(nil)
def one_kept(x)
  seen = []
  r = x.one { |y| z = y; seen << z; z }
  [r, seen]
end
p one_kept(Oth.new), one_kept(nil)
