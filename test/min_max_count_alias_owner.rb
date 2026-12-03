# min(n) and max(n) with a comparator, where the program binds its own max
# or min by alias, alias_method or define_method: the call on that class
# runs its method, and an Array's or a Range's returns the n extremes.

class Bag
  def take(n) = [:take, n]
  alias max take
end
module Picks
  def pick(n) = [:pick, n]
end
class Box
  include Picks
  alias_method :min, :pick
end
class Made
  define_method(:max) { |n| [:made, n] }
end

down = proc { |a, b| b <=> a }
cbs = [down, nil]
# a call run ahead of the statement of an Array subclass that defines max
def early(r, c) = r.max(2, &c)
p early([5, 1, 3], cbs[0])
p Bag.new.max(2, &cbs[0]), Bag.new.max(2, &down), Bag.new.max(2) { |a, b| a <=> b }
p Box.new.min(2, &cbs[0]), Box.new.min(1, &down)
p Made.new.max(3, &cbs[0])
xs = [3, 1, 2]
p xs.max(2, &cbs[0]), xs.min(2, &cbs[0]), xs.max(2, &down), xs.min(2) { |a, b| b <=> a }
p (1..5).max(2, &cbs[0]), (1..5).min(2, &cbs[1])

# a Hash in a variable: the branch's other arm is a call no method answers
hv = { a: 3, b: 1 }
p hv.max(1, &cbs[0]), hv.min(1, &cbs[0])

# a class-side max, and a method_missing bound by alias
class Cls
  def self.max(n, &cmp) = [:cls_max, n, cmp.call(1, 2)]
end
class Fb
  def fallback(name, *args, &b) = [:fb, name, args]
  alias method_missing fallback
end
def pick = proc { |a, b| a <=> b }
p Cls.max(1, &pick()), Fb.new.max(2, &pick()), [3, 1, 2].max(2, &pick())

# a method_missing bound by define_method, and a program max given a nil
# or a 0 count
class Dm
  define_method(:method_missing) { |n, *a, &b| [:dm, n, a] }
end
class Own2
  def max(n, &b) = [:own2, n, b.call(1, 2)]
end
p Dm.new.max(2, &pick()), Own2.new.max(nil, &pick()), Own2.new.max(0, &pick())
p [3, 1, 2].max(nil, &pick()), [3, 1, 2].max(0, &pick())

class SubMax < Array
  def max(n, &b) = [:sub_max, n]
end
p early(SubMax[7, 8], cbs[0]), early([5, 1, 3], cbs[0])
