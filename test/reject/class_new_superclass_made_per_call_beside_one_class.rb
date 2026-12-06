# A class made from a base made at run time, whose own body is not only declarations, is one class.
def build
  base = Class.new { def hi = 1 }
  Class.new(base) do
    @count = 0
    def y = 3
  end
end
p build.new.hi
p build.new.is_a?(build.superclass)
