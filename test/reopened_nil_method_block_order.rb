# A call on nil in a block runs NilClass's builtin method before the program's
# def of the name has run and the program's after it, whether the def is in a
# class body or a class_eval.
def kept(&b) = b
def text = nil.to_s

to_s = proc { nil.to_s }
part = lambda { "<#{nil}>" }
list = kept { nil.to_a }
is_nil = proc { nil.nil? }
equal = proc { nil == 3 }
shown = Fiber.new { loop { Fiber.yield nil.inspect } }
table = Hash.new { |_, k| [k, nil.to_s] }
number = "a"[5]
digits = proc { number.to_i }

show = lambda do
  p to_s.call, part.call, list.call, is_nil.call, equal.call, shown.resume, digits.call, text
end

show.call
p table[:a]

NilClass.class_eval do
  def to_s = "mine"
  def to_a = [7]
  def nil? = :asked
end
class NilClass
  def ==(other) = [:eq, other]
  def inspect = "none"
  def to_i = 9
end

show.call
p table[:b]
p [1, nil].any?(nil) ? 1 : 2

# A number beside nil asks nil's == back, from where that def has run too.
def beside(x) = [x == nil, [x].include?(nil)]
p beside(3), beside("s")
