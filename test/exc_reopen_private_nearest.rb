# a method closed in one exception class leaves another class's value alone,
# and the nearest class that has the name says whether it is open
class KeyError
  private def message(*a) = "mine"
  private def then = 1
  private def sec(a) = a
end
begin
  raise ArgumentError, "q"
rescue => e
  puts e.message, e.to_s
end
p IOError.new("q").then { 2 }
begin
  IOError.new("q").sec
rescue NoMethodError => e
  puts e.message
end
begin
  KeyError.new("k").sec(puts("argument"))
rescue NoMethodError => e
  puts e.message
end

class StandardError
  def open_above = 1
  protected def guarded = 2
end
class StopIteration
  def open_above = 3
  private :open_above
end
class KeyError
  protected def guarded = 4
  def peek(o) = o.guarded
end
p StopIteration.new("x").respond_to?(%w[open_above].first)
p KeyError.new("k").respond_to?(%w[open_above].first)
begin
  KeyError.new("k").guarded
rescue NoMethodError => e
  puts e.message
end
p KeyError.new("k").peek(KeyError.new("j"))
