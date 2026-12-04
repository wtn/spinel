# A `&` operand whose #to_proc answers something other than a Proc raises
# TypeError naming the class and the answer's class, as CRuby's does,
# where nil passed no block; one that answers a Proc passes it
class Nl
  def to_proc = nil
end
class Num
  def to_proc = 5
end
class Pr
  def to_proc = proc { |x| x * 2 }
end
def m = block_given?
def try
  yield
rescue TypeError => e
  p [e.class, e.message]
end
try { m(&Nl.new) }
try { [1, 2].map(&Nl.new) }
try { [1, 2].each(&Nl.new) }
try { m(&Num.new) }
p m(&nil)
p [1, 2].map(&Pr.new)
x = [Nl.new, Pr.new][ARGV.size]
try { [3].map(&x) }
begin
  p [3].map(&Nl.new)
rescue TypeError => e
  p e.message
end
