# a boxed !~ on an instance variable where one class defines !~ and another only =~
class Foo; def =~(o) = 7; end
class Own; def !~(o) = :own; end
class Holder
  def initialize(v) = @v = v
  def check = @v !~ 1
end
p Holder.new(Foo.new).check
p Holder.new(Own.new).check
