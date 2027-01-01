# A module prepended to Integer answers ahead of the class's own methods.
class Integer
  def size_name = :own
  def twice = [self, :own]
  def pair = yield(1, 2)
  def label = "own"
end
p 5.size_name, 5.twice

module Front
  def size_name = :front
  def twice = [super, :front]
  def pair = [1, 2].map { |q| yield q }
  define_method(:label) { "front" }
end
class Integer
  prepend Front
end
def name_of(x) = x.size_name
def nine(x) = x.pair { |y| next 9 }

p 5.size_name, name_of(6), 5.twice, 5.label
p 5.pair { |y| y }, nine(5)

# A Float method defined again hands its block to the newer body.
class Float
  def give = yield(1)
end
def give(x) = x.give { |y| y }
p give(1.5)
class Float
  def give = [yield(3)]
end
p give(1.5)
