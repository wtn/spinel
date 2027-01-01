# A block takes what each method that an alias reaches yields to it: a
# subclass's own, and a version of a method that only the alias keeps.
class Own
  def two = yield(1)
  alias deux two
end
class Kid < Own
  def two = yield(nil)
  alias deux two
end
def own(x) = x.deux { |y| [y.to_s, y] }
p own(Own.new)
p own(Kid.new)

class Kept
  def two = (r = yield(:z); r)
  alias old two
end
def kept(x) = x.two { |y| y.to_s }
p kept(Kept.new)
class Kept
  def two(&b) = (b ? b.call(1) : 5)
end
p kept(Kept.new)
p Kept.new.old { |y| y }

class NilClass
  def two = (r = yield(:z); r)
  alias old two
end
class String
  def two = yield(3).to_s
  alias old two
end
def text(x) = [x][0].two { |y| y.to_s }
p text(nil)
p text("s")
class NilClass
  def two(&b) = (b ? b.call(1) : :no)
end
class String
  def two = (yield(2.5); {k: 1})
end
def kept_text(x) = x.old { |y| y.is_a?(Integer) ? y / 2.0 : y }
p kept_text(nil)
p kept_text("s")
p text(nil)
