# a yield's nil reaches the Integer or Float parameter of a Method given as a block
def int(x) = [x]
def float(x) = [x]
def pair(a, b) = [a, b]
def give = yield(nil)
def pass(v) = yield(v)
def two = yield(nil, 2)
def hand(&b) = give(&b)
p give(&method(:int)), int(3)
p give(&method(:float)), float(1.5)
p two(&method(:pair)), pair(1, 2)

def one(x) = [x]
p pass(nil, &method(:one)), pass(3, &method(:one))

def handed(x) = [x]
p hand(&method(:handed)), handed(4)

def opt(x = 5) = [x]
p give(&method(:opt)), opt, opt(6)

class Kept
  def initialize(&b) = @b = b
  def none = run(&@b)
  def run = yield(nil)
end
def kept(x) = [x]
p Kept.new(&method(:kept)).none, kept(7)

def twice(x) = x * 2
begin
  give(&method(:twice))
rescue NoMethodError => e
  puts e.message
end
p twice(4)
