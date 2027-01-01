# A call in a block runs the method nil's alias stands for, with the block
# of the call, which writes a variable of the method.
class Own
  def two = block_given? ? yield(1) : :no
  alias deux two
end
class NilClass
  def two(&b) = b&.call(5)
  alias_method :deux, :two
end
def sum(x)
  t = 0
  [1, 2].each { |i| x.deux { |y| t += i * y } }
  t
end
p sum(Own.new)
p sum(nil)
