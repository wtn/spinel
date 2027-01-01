# self.method(:m) keeps its receiver where the class may have another answer for m than the top-level def.
def label = self.to_s

class Asker
  def method_missing(n, *a) = [:missing, n]
  def respond_to_missing?(*) = true
  def take = self.method(:label).call
  def other = self.method(:elsewhere).call
  def to_s = "an asker"
end
p Asker.new.take, Asker.new.other, label

# A yielding Object method that answers a new String, called on main and on a boxed value.
class Object
  def joined = self.class.to_s + (block_given? ? "b" : "")
  def through = joined
end
p joined, joined { 1 }, joined.size, through, self.joined
[7, "a", nil, :s].each { |x| p x.joined, x.joined { 1 } }
y = [7, "a"].last.joined
p y, y.size, y + "z"
