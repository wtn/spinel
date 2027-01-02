# An Array a block answers through a method that may also answer nil, and then a push of another kind: the Array is
# the one the block built or handed on, and takes the element.
WORDS = ["s"]

def given
  return yield if block_given?
end
r = given { ["a"] }
r << 9
p r, given { 3 }, given
q = given { WORDS }
q.push(1.5)
p WORDS, WORDS.equal?(q)

def unless_off(off = false)
  yield unless off
end
f = unless_off { [1.5] }
f << 3
p f, unless_off(true) { [0.5] }
n = unless_off { [1] }
n.unshift("z")
p n

# a new Array of a builtin's
a = given { "a b".split }
a << 9
p a
b = unless_off { [1, 2].map { |i| i + 1 } }
b.concat([:s])
p b

def called(on = true, &blk)
  blk.call if on
end
c = called { ["c"] }
c << nil << 4
p c, called(false) { ["d"] }

class Keeper
  def initialize = @kept = ["k"]
  attr_reader :kept
  def each_kept = (yield(@kept) if @kept)
end
k = Keeper.new
k.each_kept { |kept| kept }.push(7)
p k.kept
