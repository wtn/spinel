# A slot that holds an instance of a program's exception class and one of a
# builtin class is an exception: it reaches the builtin's methods and the
# class's own.
class AppError < StandardError
  attr_accessor :code
  def initialize(message = "app", code = 4)
    super(message)
    @code = code
  end

  def twice(n = @code)
    n * 2
  end
end

class DiskError < IOError
  def message
    "disk: #{super}"
  end
end

module Tagged
  def tag
    "tagged"
  end
end

class TagError < StandardError
  include Tagged
end

def io_error
  raise IOError, "io"
rescue => e
  e
end

def report(e)
  puts e.full_message(highlight: false, order: :top).lines.first[/: .*/]
  puts "#{e.class} #{e.message} #{e}"
  p e, e.backtrace.nil?, e.cause
  p e.is_a?(AppError), e.is_a?(StandardError), AppError === e
end
report(AppError.new)
report(io_error)
report(DiskError.new("full"))

# own methods, a writer, and a class without them
def own(e)
  e.code = 8
  e.code += 1
  p e.code, e.twice, e.twice(3), e.respond_to?(:code)
rescue NoMethodError => x
  puts x.message
end
own(AppError.new)
own(io_error)

def tag_of(e)
  e.tag
rescue NoMethodError => x
  x.message
end
puts tag_of(TagError.new), tag_of(io_error)

# an attribute that starts nil
class Server
  attr_reader :error
  def initialize
    @error = nil
  end

  def fail_with(e)
    @error = e
  end

  def status
    e = @error
    e ? "#{e.class}: #{e.message}" : "up"
  end
end
s = Server.new
puts s.status
s.fail_with(AppError.new("down"))
puts s.status
p s.error.code
s.fail_with(io_error)
puts s.status
s.fail_with(nil)
p s.error

# the ways a slot is given its value
Slot = Struct.new(:e)
def both
  yield AppError.new("y")
  yield io_error
end
2.times do |i|
  a = i == 0 ? AppError.new("cond") : io_error
  b = if i == 1
    AppError.new("if")
  else
    io_error
  end
  c = case i
      when 0 then AppError.new("case")
      when 1 then io_error
      end
  d = (i == 0 ? nil : AppError.new("or")) || io_error
  puts [a, b, c, d].map(&:message).join(" ")
  a, b = b, a
  puts a.message, b.message
  w = Slot.new(AppError.new("slot"))
  puts w.e.message
  w.e = io_error if i == 1
  puts w.e.message
end
both { |e| puts e.message, e.is_a?(AppError) }

# equality is of the class and message
x = AppError.new("k")
y = x
x = io_error if ARGV[0]
p x == y, x.equal?(y), x == io_error, x == AppError.new("k"), x == nil
z = AppError.new("k")
p x == z, z == x, x != z, x.eql?(z), z.eql?(x), y.equal?(x), y.eql?(x), z.equal?(x)

# one object is one value in a container, whichever slot it was read from
list = [y, 1]
p list.include?(x), list.index(x), [x, 1].include?(z), [x, y].uniq.size
p list[0] == x, x == list[0], list[0].equal?(x), x.equal?(list[0])
p [y] == [x], Slot.new(y) == Slot.new(x), {a: y} == {a: x}, {a: y}.key(x)
p({y => 1}[x], {x => 1}[y], ([y, 3] - [x]).size)
r = case y
    when x then "same"
    else "other"
    end
puts r

# raised again, each to its own class
[0, 1].each do |i|
  e = AppError.new("again", 7)
  e = io_error if i == 1
  begin
    raise e
  rescue AppError => r
    p r.code
  rescue IOError => r
    p r.message
  end
end

# a slot that later holds something else
v = AppError.new("first")
puts v.message
v = io_error
puts v.message
v = 5
p v
v = AppError.new("last")
p v.code

# to_str is no method of an exception, joined or rescued
def try
  p yield
rescue NoMethodError
  p :no_method
end
class Coded < StandardError
  def code = 2
end
def coded(k) = k == 0 ? Coded.new("a") : IOError.new("d")
[0, 1].each do |k|
  e = coded(k)
  try { e.code }
  try { e.to_str }
  p e.respond_to?(:to_str), e.respond_to?(:to_s)
end
begin
  raise "z"
rescue => e
  try { e.to_str }
  p e.respond_to?(:to_str), e.respond_to?(:message)
end
