# A program's own tap answers a nil block-pass: no LocalJumpError is raised
# in its place.
class Foo
  def tap(&b) = b ? b.call(:blk) : :none
end
pr = nil
p Foo.new.tap(&pr)
class Object
  def tap(&b) = b ? b.(self) : :otap
end
x = [1]
p x.tap(&pr), 5.tap(&pr)
