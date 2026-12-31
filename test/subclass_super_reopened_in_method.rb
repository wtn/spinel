# A method of a String or Range subclass whose super reaches a method that a
# method of the program defines in the builtin class while it runs.
class Tag < String
  def foo(a, b = size) = "t" + super
  def same = super
  def push = super
  def respond_to_missing?(name, include_private = false) = name.end_with?("?") || super
end

class Span < Range
  def foo(a) = super + 1
end

def answers(value, name) = p(value.respond_to?(name))

def define
  String.class_eval do
    def foo(a, b = size) = "#{self}-#{a}-#{b}"
    def same = self
    def push = self << "z"
    def respond_to_missing?(name, include_private = false) = name == :bar || super
  end
  Range.class_eval do
    def foo(a) = first + a
  end
  tag = Tag.new(+"abc")
  p tag.foo(1), tag.foo(1, 2), "s".foo(3)
  p tag.same.equal?(tag), tag.same.class
  tag.push
  p tag, tag.class
  answers tag, :ready?
  answers tag, :bar
  answers tag, :nope
  p Span.new(1, 4).foo(2), (5..6).foo(1)
ensure
  String.class_eval do
    undef_method :respond_to_missing?
    def respond_to_missing?(name, include_private = false) = super
  end
end

define
tag = Tag.new("d")
answers tag, :ready?
answers tag, :bar
