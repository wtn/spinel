# The added keyword rest would show in the arity.
class A
  def f(*a) = p(*a)
  ruby2_keywords :f
end
p A.instance_method(:f).arity
