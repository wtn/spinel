# The flagged Hash would be seen: the rest parameter is read other than as a last splat.
class A
  def f(*a) = a.last
  ruby2_keywords :f
end
p A.new.f(x: 1)
