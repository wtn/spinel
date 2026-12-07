# A class whose respond_to? is an alias of another method answers with that
# method: respond_to_missing? is not asked for a value that may be of it.
class A
  def respond_to_missing?(n, p = false) = n.to_s.start_with?("a_")
end
class Al < A
  def my_rt(n, p = false) = n == :al
  alias respond_to? my_rt
end
class Am < A
  def my_rt2(n, p = false) = n == :am
  alias_method :respond_to?, :my_rt2
end
class Plain < A; end

a = rand(2) > 5 ? A.new : Al.new
p a.respond_to?(:a_1)
b = rand(2) > 5 ? A.new : Am.new
p b.respond_to?(:a_1)
c = rand(2) > 5 ? Al.new : A.new
p c.respond_to?(:a_1), c.respond_to?(:zz)

r = []
[A.new, Al.new, Am.new, Plain.new].each { |o| r << o.respond_to?(:a_1) << o.respond_to?(:zz) }
p r
