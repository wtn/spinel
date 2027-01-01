# A boxed receiver's call with a block that writes a local variable runs the method the program gives a Float beside a class
# of its own.
class Own
  def two = yield(1)
end

class Float
  def two(&b) = b&.call(5)
end

def sum(x)
  t = 0
  x.two { |y| t += y }
  t
end

def last(x)
  t = [0]
  x.two do |y|
    next if y > 4
    t = [t, y]
  end
  t
end

p sum(Own.new), last(Own.new)
p sum([2.5, Own.new, 3][ARGV.size]), last([2.5, Own.new, 3][ARGV.size])
begin
  sum([2.5, Own.new, 3][ARGV.size + 2])
rescue NoMethodError => e
  puts e.message
end
