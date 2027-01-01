# A Proc kept in a global or an instance variable and run by something other
# than a .call on it takes any argument
$pair = proc { |x, c| [x, c] }
$split = proc { |(a, b), c| [a, b, c] }
$lam = lambda { |x, c| [x, c] }

p Object.new.instance_exec([1, 2], 3, &$pair)
p String.class_exec([1, 2], "c", &$split)
g = proc(&$pair)
p g.call([1, 2], 3), g.call(:a, 2.5)

def twice = [yield([1, 2], 3), yield("s", nil)]
def later(&b) = b.call([1, 2], :z)
p twice(&$pair), later(&$split), later(&$lam)

$either = proc { |x, c| [c, x] }
chosen = $either || nil
p chosen.call("x", [3])

$copy_of = proc { |x, c| { x => c } }
$copy = $copy_of
p Object.new.instance_exec("k", [1], &$copy)

$kept = proc { |x, c| [:kept, x, c] }
def kept = $kept
p kept.call([1], "two")

class Holder
  def initialize
    @add = proc { |x, c| [x, c] }
    @join = lambda { |x, c| "#{x}#{c}" }
    @run = proc { |x, c| [c, x] }
  end
  def curried = @add.curry[[1, 2]]["b"]
  def composed = (@join >> proc { |s| s.size }).call([1, 2], "abc")
  def bound = @run.method(:call).call([1, 2], "r")
end
h = Holder.new
p h.curried, h.composed, h.bound

# one that only .call runs keeps its Integer parameters
$sum = proc { |a, b| a + b }
p $sum.call(1, 2)

p ($either || nil).call([1], "z")
alias $other $aliased
$aliased = proc { |x, c| [x, c] }
p $other.call("al", 1)
p Object.new.instance_exec([2], 3, &$other)
alias $alone $once
$once = proc { |x, c| [x, c] }
p $alone.call("one", [1])
