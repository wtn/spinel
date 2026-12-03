# A `&.` sort with a boxed comparator on a boxed receiver, in a program
# with a sort of its own: the Array sorts with the comparator, and the
# program's method takes it as written.
class Crate
  def sort(&b) = [:own_sort, b.lambda?, b.arity]
end
held = [[3, 1, 2], Crate.new, nil]
lam = [->(a, b) { b <=> a }, 1][0]
held.each { |v| p v&.sort(&lam) }
