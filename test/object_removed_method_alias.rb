# A top-level alias of a method that Object has lost raises, and one of a
# method that Object defines again after a removal is Object's.
class Object
  def kept = 1
  def again = 2
  def lost = 3
end
class Object
  remove_method :again
  remove_method :lost
  def again = [:again, self.class]
end
alias kept2 kept
alias kept3 kept2
alias again2 again
p kept2, 5.kept3, again2, "s".again2
at_exit do
  p $!.class, $!.message
  exit 0
end
alias lost2 lost
p :not_reached
