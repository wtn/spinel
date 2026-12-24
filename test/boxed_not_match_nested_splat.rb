class Own
  def !~(x) = x
end
class Other
  def =~(x) = true
end
def operand
  puts "operand"
  true
end
def wrap(x) = [x]
def match(a, b, c) = a.!~(*wrap(b.!~(*wrap(c.!~(*wrap(operand))))))
[Own.new, Other.new].each { |v| p match(v, v, v) }
