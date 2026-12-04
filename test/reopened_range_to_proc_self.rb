# A proc made in a method of a reopened Range reads that method's self,
# which Range's methods take by value, and `&r` on a Range whose to_proc
# the program defines calls that to_proc, as CRuby does.
class Range
  def to_proc = proc { |x| [:rng, x, first, self] }
  def stepper = proc { |x| x + size }
end
def ap(&b) = b ? b.call(7) : :noblk
p (1..3).to_proc.call(5)
pr = (2..4).to_proc
p pr.call(1), pr.(2)
p ap(&(1..3))
r = (4..6)
p ap(&r), [10, 20].map(&r)
p (1..4).stepper.call(1)
