# `nil&.respond_to?` is nil in a condition too, and nil answers its private
# names when asked with a true second argument.
def guarded(s)
  if s&.respond_to?(:to_s) then p :yes else p :no end
  unless s&.respond_to?(:nil?) then p :skipped end
  p(s&.respond_to?(:to_i) ? :value : :none)
  p s&.respond_to?(:to_s)
end
guarded(1)
guarded(nil)

def word(w)
  if w&.respond_to?(:to_s) then p :yes else p :no end
end
word("a")
word(nil)

class Box
  def initialize(x) = @x = x
  def ask = p(@x.respond_to?(:puts, true))
end
Box.new(1).ask
Box.new(nil).ask

$g = 1
p $g.respond_to?(:puts, true)
$g = nil
p $g.respond_to?(:puts, true)

def local(n)
  v = n > 0 ? n : nil
  p v.respond_to?(:puts, true), v.respond_to?(:puts)
end
local(1)
local(0)

def keyword(k: nil) = p(k.respond_to?(:raise, true))
keyword(k: 1.5)
keyword

def param(s) = p(s.respond_to?(:puts, true), s.respond_to?(:puts, false))
param(1)
param(nil)

# the same for is_a? and kind_of?
def kinds(s)
  if s&.is_a?(Object) then p :object else p :none end
  if s&.kind_of?(Integer) then p :int else p :other end
  p(s&.is_a?(Comparable) ? :cmp : :no)
end
kinds(1)
kinds(nil)

# a number that is never nil still takes one branch, so the other is not compiled
def b(s)
  if s&.is_a?(Integer)
    p s.succ
  else
    p s.upcase
  end
end
b(5)
