# A boxed receiver whose class has its own `binding` takes that method and
# its eval, and `&.` on nil returns nil, beside the literal Proc#binding.eval.
class X
  def binding = self
  def eval(s) = "user eval #{s.size}"
end
v = [X.new, proc { $1 }][0]
p v.binding.eval("proc { |m| $~ = m }")
a = [proc { 1 }, nil]
p a[1]&.binding&.eval("proc { |m| $~ = m }")
