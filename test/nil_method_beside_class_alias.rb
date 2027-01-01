# nil runs its own method of a name that is an alias in the receiver's class, whatever nil's method of the aliased name does
class NilClass
  def deux = :nil_deux
  def trois = :nil_trois
  def drei = :nil_drei
  def upper = "nil up"
  def each_drei = yield("nil")
end
class Integer
  def two = 5
  alias deux two
  def three = 3
  alias drei three
  def each_three = yield(3)
  alias each_drei each_three
end
class Float
  def two(n) = n
  alias deux two
end
class String
  def two = "s"
  alias deux two
  alias upper upcase
end

def number(x) = x.deux
def counted(x) = x.deux(1)
def text(x) = x.deux
def upper(x) = x.upper
def third(x) = x.drei
def block(x) = x.each_drei { |y| y }
p number(1), number(nil)
p counted(2.5), (counted(nil) rescue $!.class)
p text("a"), text(nil)
p upper("a"), upper(nil)
p third(1), third(nil)
p block(1), block(nil)

# nil's alias keeps the method it was made of
class NilClass
  def four = :first
  alias vier four
end
class Integer
  def four = 4
  alias vier four
end
def fourth(x) = x.vier
p fourth(1), fourth(nil)
class NilClass
  def four = :second
end
p fourth(1), fourth(nil), nil.four
