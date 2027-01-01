# to_i and to_int of a value of several kinds raise NoMethodError where the value's class has none
def int(x) = x.to_i
def whole(x) = x.to_int

def try
  p yield
rescue NoMethodError => e
  puts e.message
end

M = "ab".match(/b/)
[/a/, proc { 1 }, [1].each, 1.method(:+), 1.method(:+).unbind, M, Random.new(1), Thread.current,
 StandardError.new("x"), Mutex.new, Queue.new, [1], 1..2, { a: 1 }, :a, true, Object.new, Float].each do |x|
  try { int(x) }
  try { whole(x) }
end

["12ab", nil, Time.at(7), $stdin].each do |x|
  try { int(x) }
  try { whole(x) }
end

[5, 2.9, -2.9, 7r / 2, Complex(3, 0)].each { |x| p [int(x), whole(x)] }

class Box
  def to_i = 41
  def to_int = 42
end
p int(Box.new), whole(Box.new)
