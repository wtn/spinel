# A builtin's method stands ahead of Object's of the same name, and a call on a
# boxed value with a count it does not take raises ArgumentError.
class Object
  def times(*args) = [:object, args]
  def upcase(*args) = [:object, args]
  def succ(*args) = [:object, args]
  def rotate(*args) = [:object, args]
end

def try(label)
  puts "#{label}: #{yield.inspect}"
rescue ArgumentError => e
  puts "#{label}: #{e.class} #{e.message}"
end

one = [1]
none = []
[3, "ab", :ab, [3, 1, 2], nil, 2.5].each do |v|
  try("times(1)") { v.times(1) }
  try("times(*one)") { v.times(*one) }
  try("times(1, *one)") { v.times(1, *one) }
  try("upcase(*one)") { v.upcase(*one) } unless v.is_a?(String) || v.is_a?(Symbol)
  try("succ(*one)") { v.succ(*one) }
  try("succ(*none)") { v.succ(*none) }
  try("rotate(1, *one)") { v.rotate(1, *one) }
  try("rotate(*one)") { v.rotate(*one) }
end
