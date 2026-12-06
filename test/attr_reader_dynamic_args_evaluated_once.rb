# a reader called with a splat or `**`: the receiver, then each argument, run once and in that order; the count of the
# values they give raises ArgumentError ahead of the read, and a receiverless `v(...)` or `v(*a)` counts the same way
class D
  attr_reader :v
  def initialize = @v = 7
  def fwd(...) = v(...)
  def rest(*a, **k, &b) = v(*a, **k, &b)
end

def recv = (print "r "; D.new)
def spl(x) = (print "a "; x)
def kws(x) = (print "k "; x)

def t
  p yield
rescue ArgumentError => e
  puts e.message
end

t { recv.v(*spl([1])) }
t { recv.v(*spl([])) }
t { recv.v(**kws({z: 1})) }
t { recv.v(**kws({})) }
t { recv.v(*spl([]), **kws({})) }
t { recv.v(*spl([2]), **kws({z: 1})) }
t { recv.v(*spl([]), **kws({z: 1})) }
t { D.new.fwd(1) }
t { D.new.fwd }
t { D.new.fwd(k: 1) }
t { D.new.fwd { 1 } }
t { D.new.rest(1) }
t { D.new.rest }

# a parenthesized receiver and operands run in order, an empty splat or `**` operand still runs, and the splat's length is the one it had when it was run
a = D.new
t { (print "r "; a).v(*(print "a "; [1])) }
t { (print "r "; a).v(*(print "a "; [])) }
t { (print "r "; a).v(**(print "k "; {z: 1})) }
t { (print "r "; a).v(**(print "k "; {})) }
t { (print "r "; a).v(1, *(print "s "; []), &(print "b "; nil)) }
arr = [1]
t { a.v(*arr, **(arr.clear; {})) }
