# Array(yield) and Hash(yield) where one block hands on an Array or a Hash that something else holds, and the blocks
# answer several kinds: the value itself at each call, and never one kind's memory read as another's.
HELD = [7]
HASH = { a: 1 }

def conv
  return Array(yield) if block_given?
end
a = conv { HELD }
p a, conv { "s" }, conv { 2**70 }, conv { [1.5] }, conv { nil }
p a.equal?(HELD)
a << 8
p HELD

def tail = Array(yield)
pr = proc { HELD }
p tail(&pr).equal?(HELD), tail { ["s"] }, tail { 1..3 }

def to_hash_of
  return Hash(yield) if block_given?
end
p to_hash_of { HASH }.equal?(HASH), to_hash_of { { "s" => "x" } }, to_hash_of { nil }, to_hash_of { { 1 => 2 } }

# a conditional's arm that is more than the yield
def either
  if block_given? then yield || [] else nil end
end
p either { HELD }.equal?(HELD), either { ["s"] }, either { 2.5 }, either { nil }, either
def parens = block_given? ? (yield) : nil
p parens { [1] }, parens { [1, "x"] }, parens { "s" }

# an instance of an Array subclass is an Array already
class List < Array; end
LIST = List.new([4])
def size_of = Array(yield).size
p tail { LIST }.equal?(LIST), size_of { LIST }, size_of { HELD }, size_of { "s" }

# one kind at each call
def same = Array(yield)
p same { [1] }.sum, same { 2 }.sum
