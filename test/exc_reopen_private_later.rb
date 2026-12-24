# a call that runs before a later reopening closes the name is not refused
class KeyError
  def sec = 1
end
class IndexError
  def old = 2
end
def g
  raise KeyError, "k"
rescue => e
  e.sec
end
p g
e = IndexError.new("i")
begin
  raise e
rescue => x
  p x.old
end
class KeyError
  private :sec
end
class IndexError
  private
  def old = 3
end
# a def and a call that come after the reopening are refused
def h
  raise KeyError, "k"
rescue => e
  e.sec
end
begin
  p h
rescue NoMethodError => x
  puts x.message
end
