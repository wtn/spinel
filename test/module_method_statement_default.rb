# A Module method named by a method object is copied onto the class, one with
# many readable helpers runs as a class-body statement, and a default that
# calls a readable helper runs
class Module
  def hi = puts("hi")
  def h1 = 1
  def h2 = h1 + 1
  def h3 = h2 + 1
  def run
    puts "run #{h3}"
  end
  def with_default(x = h3)
    puts "default #{x}"
  end
end

class Bar; end

Bar.method(:hi).call

class C
  run
  with_default
end
