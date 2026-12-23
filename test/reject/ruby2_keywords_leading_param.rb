# Keywords alone would fill the required parameter in CRuby.
class A
  def f(b, *a) = p(b, *a)
  ruby2_keywords :f
end
A.new.f(x: 1)
