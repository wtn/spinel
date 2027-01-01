# Array(yield) where the blocks of the call sites have values of different types
def show = p(Array(yield))
show { 1.5 }
show { { a: 1 } }
show { ["a"] }
show { nil }
show { 1..3 }

def conv = Array(yield)
p conv { "a" }, conv { [1, 2] }, conv { nil }, conv { [1, "x"] }

def count = Array(yield).size
p count { [1.5, 2.5] }, count { "ab" }

def kept
  x = Kernel.Array(yield)
  x + [0]
end
p kept { 7 }, kept { [:b] }

def early
  return Array(yield) if block_given?
  []
end
p early { 2.5 }, early { { b: 2 } }, early

class Box
  def fill = (@items = Array(yield); @items.map { |v| [v] })
  def to_a = [:box]
end
p Box.new.fill { "s" }, Box.new.fill { [3, 4] }, Box.new.fill { Box.new }

# the Array of a variable is the same one where the blocks agree
def same = Array(yield)
a = [1, 2]
p same { a }.equal?(a), same { [3] }

# the conversion handed to concat on a literal of another kind
def joined = [0].concat(Array(yield))
def joined_str = ["q"].concat([""], Array(yield))
def spliced
  a = [0]
  a[0, 1] = Array(yield)
  a
end

def replaced
  a = [0]
  a.replace(Array(yield))
  a
end

p joined { { a: 1 } }, joined { 2**70 }, joined { 3 }, joined { "a" }, joined { nil }
p joined_str { ["a"] }, joined_str { true }
p spliced { 3 }, spliced { [1, "x"] }
p replaced { 3 }, replaced { "a" }, replaced { nil }

# the kinds of the blocks agree, or the other one is nil
def front = [0.5].insert(0, *Array(yield))
def kept
  y = Array(yield)
  [0.5].concat(y)
end
p front { 3 }, front { (1..3) }, front { [7, 8] }
p kept { 3 }, kept { [1, 2] }, kept { nil }

# the Array in a variable, and handed to the caller
def grown
  z = [0]
  z += Array(yield)
  z << "end"
  z
end
def given = Array(yield)
p grown { [1, "x"] }, grown { nil }, grown { 2.5 }
x = given { 1.5 }
x << 9
y = given { ["b"] }
y << :c
p x, y, [0.5].concat(given { [7] })

# a Proc, a Method or an ivar's block may answer an Array that something else holds: that same Array
def whole = Array(yield)
HELD = [7]
def held = HELD
class Keeps
  def initialize(&b) = @b = b
  def go = whole(&@b)
end
pr = proc { HELD }
p whole(&pr).equal?(HELD), whole(&method(:held)).equal?(HELD), Keeps.new { HELD }.go.equal?(HELD)
whole(&pr) << 8
p HELD, whole { [1] }, whole { ["s"] }
