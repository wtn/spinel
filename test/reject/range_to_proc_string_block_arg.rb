# spinel: reject-unsupported: `&` on a Range of Strings, where the program defines Range#to_proc
# The program's Range#to_proc runs for an Integer Range: `&` on a Range of
# Strings is refused, where it passed no block (CRuby calls Range#to_proc
# and prints [:rng, 7, 1] and [:rng, 7, "a"]).
class Range
  def to_proc = proc { |x| [:rng, x, first] }
end
def ap(&b) = b ? b.call(7) : :noblk
p ap(&(1..3))
p ap(&("a".."c"))
