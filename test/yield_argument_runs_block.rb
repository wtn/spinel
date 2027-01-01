# An argument of a yield that runs the same block: the run sets the block's
# parameters, and the arguments ahead of it keep their values.

def nested = yield(1, yield(2, 3))
p nested { |x, y| x * 10 + y }
p nested { |x| x }
def nested_pair = yield(1, yield(2, 3))
p nested_pair { |x, y| [x, y] }

def three(s) = yield(s + "a", yield(s + "b", "c"), yield("d", "e"))
p three("q") { |x, y, z| [x, y, z] }

def called(&b) = b.call(1, b.call(2, 3))
p called { |x, y| x * 10 + y }

# the block handed on
def give(x) = yield(x, 2)
def by_name(&b) = yield(1, give(5, &b))
def by_amp(&) = yield(1, give(5, &))
def by_block = yield(1, give(5) { |q| yield(q, 2) })
p by_name { |x, y| x * 10 + y }
p by_amp { |x, y| x * 10 + y }
p by_block { |x, y| x * 10 + y }

class Base
  def run = yield(5, 2)
end
class Child < Base
  def run = yield(1, super)
end
p Child.new.run { |x, y| x * 10 + y }

# only where it runs
def maybe(c) = (c && yield(1, yield(2, 3)))
p maybe(nil) { |x, y| puts "run"; x + y }
p maybe(true) { |x, y| puts "run"; x + y }

def splat(*a) = yield(*a, yield(7, 8))
p splat(1) { |x, y| [x, y] }
def keys = yield(a: 1, b: yield(a: 2, b: 3))
p keys { |a:, b:| [a, b] }

# the arguments after the one that runs the block keep their place
def show(text, value) = (print text; value)
def ordered = yield(show("a", 1), yield(show("b", 2), 0), show("c", 3))
p ordered { |x, *rest| [x, rest] }
def sizes(s) = yield(s.size, yield(s << "b", 0), (s << "c").size)
p sizes(+"a") { |x, y, z = nil| [x, y, z] }
def late = yield(1, yield(2, 3), (raise "late"))
runs = 0
begin
  late { |a, b| runs += 1; a }
rescue => e
  p e.message, runs
end

# a keyword argument that runs the block
def keyed = yield(1, k: yield(2, 3))
p keyed { |x, y| next 77 if x == 2; [x, y] }
def keyed2 = yield(1, k: yield(2, 3))
p keyed2 { |x, y = 5, k: 0| [x, y, k] }
def spread(**o) = yield(1, **o, z: yield(2, z: 3))
p spread(q: 9) { |a, **o| [a, o] }
