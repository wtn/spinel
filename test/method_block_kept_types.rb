# a Method given as a block takes what a yield passes beside a direct call with an Integer, a Float or a Symbol
class Kept
  def initialize(&b) = @b = b
  def pass(v) = run(v, &@b)
  def none = run(nil, &@b)
  def run(v) = yield(v)
end

def text(x) = [x]
p Kept.new(&method(:text)).pass("s"), text(3)

def sym(x) = [x]
p Kept.new(&method(:sym)).pass([1]), sym(:a)

# nil beside an Integer and a Float
def int(x) = [x]
def float(x) = [x]
p Kept.new(&method(:int)).none, int(3)
p Kept.new(&method(:float)).none, float(1.5)
