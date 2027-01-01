# an ivar in the body of main's `class << self` is the singleton class's own
class << self
  @v = 1
  p @v
  @w ||= "s"
  p @w, defined?(@v), defined?(@z)
  x = 2
  @v += x
  p @v
  @list = [1, 2]
  @list.each { |i| p i + @list.size }
  p :set if @v
end

@v = 5
class << self
  p @v
  @v, @u = 7, 8
  p @v, @u
end
p @v

class Other
  class << self
    @v = :other
    p @v
  end
end
class << self
  p @v
end
