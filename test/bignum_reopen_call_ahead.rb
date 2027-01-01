# A call on a Bignum in a method, a lambda or a block that runs ahead of the
# def a reopening of Integer adds raises NoMethodError until the def has run.
BIG = 2**70

def plain(x) = x.up
def args(x) = x.over(3, by: 2)
def block(x) = x.give { |y| y + 1 }
def either(x) = x.kept
later = ->(x) { x.up }

def try
  p yield
rescue NoMethodError => e
  p e.message, e.name, e.receiver
end

try { plain(BIG) }
try { plain(4) }
try { args(BIG) }
try { block(BIG) }
try { later.call(BIG) }
[BIG, "a", 4].each { |v| try { either(v) } }

class Integer
  def up = self + 1
  def over(a, by: 1) = self * a + by
  def give = yield(self)
  def kept
    raise "x" if self > 5
    to_s
  rescue RuntimeError => e
    [self, e.message]
  end
end

try { plain(BIG) }
try { plain(4) }
try { args(BIG) }
try { block(BIG) }
try { later.call(BIG) }
[BIG, "a", 4].each { |v| try { either(v) } }

# a def under a condition counts once it has run
def maybe(x) = x.rare
try { maybe(BIG) }
class Integer
  if BIG < 0
    def rare = 1
  end
end
try { maybe(BIG) }
