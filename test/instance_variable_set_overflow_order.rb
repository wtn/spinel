# A name set near the end of the stack keeps its place ahead of an ivar set later
class Box
  def set = @a = 1
end

def deep(n, at, o, name)
  $depth = n
  o.instance_variable_set(name, 1) if n == at
  deep(n + 1, at, o, name) + 1
end

def pad(k, at, o, name) = k == 0 ? deep(0, at, o, name) : pad(k - 1, at, o, name) + 1

def overflow(k, at, o, name)
  Fiber.new do
    pad(k, at, o, name)
  rescue SystemStackError
    $depth
  end.resume
end

misplaced = 0
kept = 0
4.times do |k|
  last = overflow(k, -1, Box.new, :@x)
  400.times do |j|
    box = Box.new
    box.instance_variable_set(:@first, 0)
    name = :"@n#{k}_#{j}"
    overflow(k, last - j, box, name)
    set = box.instance_variable_defined?(name)
    box.set
    kept += 1 if set
    misplaced += 1 if box.instance_variables != (set ? [:@first, name, :@a] : [:@first, :@a])
  end
end
p kept > 0
p misplaced
