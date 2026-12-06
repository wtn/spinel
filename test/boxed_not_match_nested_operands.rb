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
def match(a, b, c) = a !~ (b !~ (c !~ operand))
[Own.new, Other.new].each { |v| p match(v, v, v) }
def guarded(value)
  value&.!~(operand)
end
[nil, Own.new, Other.new].each { |v| p guarded(v) }
