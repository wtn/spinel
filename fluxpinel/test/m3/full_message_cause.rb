# full_message writes the causes of the exception after its own part, and ahead
# of it with order: :bottom.
def show(e, **opts)
  puts e.full_message(highlight: false, **opts).gsub(/[^\s]*\//, "")
rescue => x
  puts "#{x.class}: #{x.message}"
end

def one = raise("one")
def two = (one rescue raise(IOError, "two"))
def three = (two rescue raise(RangeError, "three\nlines"))

e = (three rescue $!)
show(e)
show(e, order: :bottom)
show(e, order: "bottom")
show(e, order: :top)
show(e, order: :side)
show(e, order: 5)
puts e.full_message(highlight: true, order: :bottom).gsub(/[^\s]*\//, "").lines.grep(/\e/)

alone = begin
  begin
    raise "in"
  rescue
    raise "out", cause: nil
  end
rescue => x
  x
end
show(alone)
show(RuntimeError.new("never raised"))

class Own < StandardError
  def detailed_message(**opts) = "own #{opts}"
end
class None < StandardError
  def detailed_message(**) = nil
end
class Thrown < StandardError
  def detailed_message(**) = throw(:out, :thrown)
end
class Raised < StandardError
  def detailed_message(**) = raise("inner")
end
def over(cause)
  raise cause, "in"
rescue StandardError
  raise "out" rescue $!
end
show(over(Own), extra: 1)
show(over(None))
p catch(:out) { over(Thrown).full_message }
show(over(Raised))
show(over(Own))

def many(n)
  return raise("level 0") if n == 0
  begin
    many(n - 1)
  rescue
    raise "level #{n}"
  end
end
puts (many(3) rescue $!).full_message(highlight: false).scan(/level \d/)

begin
  e.full_message(1)
rescue ArgumentError => x
  puts x.message
end
begin
  e.detailed_message(highlight: 5)
rescue ArgumentError => x
  puts x.message
end
