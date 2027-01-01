# a marshal_dump that answers its own object, or another of its class
class Own
  def marshal_dump = self
end
class Fresh
  def marshal_dump = Fresh.new
end
class Box
  def initialize(x) = @x = x
  def marshal_dump = @x
end
class Sub < Box; end
class List < Array
  def marshal_dump = self
end
class Text < String
  def marshal_dump = Text.new("a")
end
class Oops < StandardError
  def marshal_dump = Oops.new("q")
end
Pair = Struct.new(:a) do
  def marshal_dump = self
end
module Outer
  class In
    def marshal_dump = self
  end
end
def try
  p Marshal.dump(yield)
rescue RuntimeError => e
  puts "#{e.class}: #{e.message}"
end

try { Own.new }
try { [1, Own.new] }
try { Fresh.new }
try { Box.new(Box.new(1)) }
try { Box.new(Sub.new(1)) }
try { Sub.new(Box.new(1)) }
try { Box.new([Box.new(nil)]) }
try { Box.new(Box) }
try { List.new([1]) }
try { Text.new("b") }
try { Oops.new("a") }
try { Pair.new(1) }
try { Outer::In.new }
