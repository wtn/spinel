# A method added to Integer or Float calls the def that is live where it runs.
class Integer
  def twice = base + base
  def base = 1
  def deep = [twice, base]
  def each_base = [1, 2].map { |x| x + base }
  def later = -> { base }
end
class Float
  def twice = base * 2
  def base = 0.5
end
def in_method(x) = x.twice
class Holder
  def run(x) = x.deep
end
KEPT = 5.later
p 5.twice, 5.deep, 5.each_base, 2.5.twice, in_method(5), Holder.new.run(5), KEPT.call
class Integer
  def base = 10
end
p 5.twice, 5.deep, 5.each_base, 2.5.twice, in_method(5), Holder.new.run(5), KEPT.call
if ARGV.empty?
  class Float
    def base = 2.5
  end
end
2.times { |i| p (i + 5).twice, 2.5.twice }
class Integer
  def twice = base - 1
end
p 5.twice, 5.deep, in_method(5)
# ...also where the def yields and the call gives no block
class Integer
  def fetched = (yield([self, 1]) if block_given?) || [self]
  def through = fetched
end
class Float
  def fetched = (yield([self, 1]) if block_given?) || [self]
end
def fetch(x) = x.fetched
p fetch(5), 5.through, 2.5.fetched
class Integer
  def fetched = (yield([self, 2]) if block_given?) || [self, 2]
end
p fetch(5), 5.through, 2.5.fetched
