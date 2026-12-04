# methods on a boxed receiver that may be a builtin value, in a program
# where a class of its own defines methods: the class's method answers
# for its instances, and a builtin value lists its methods, as CRuby's
# do. A class the receiver cannot hold is no reason to refuse the list.
class F
  def own = 1
end
class D
  def methods(all = true) = all ? [:d_own] : []
end
xs = [F.new, "str", 1, nil]
xs.each { |x| p [x.methods.include?(:own), x.methods.include?(:upcase), x.methods.include?(:times)] }
p D.new.methods, D.new.methods(false)
ys = [D.new, "s", 2]
ys.each { |y| p [y.methods.include?(:upcase), y.methods.include?(:d_own)] }
f = ys.size > 1
ys.each { |y| p y.methods(!f).size }
ys.each { |y| p y.methods(f).include?(:upcase) }
