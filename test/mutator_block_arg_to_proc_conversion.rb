# spinel: gc-stress
# A builtin mutator's `&x`, in a program with a class of its own that
# defines to_proc: the mutator calls no block, but x is converted as CRuby
# converts it, the program object's to_proc runs once and a value with no
# conversion raises TypeError. With and without a splat, on a typed Array,
# on a receiver that may be an Array or a String, and for a literal object.
$log = []
class C
  def to_proc = ($log << :to_proc; proc { |v| v })
end
class D
  def to_proc = 5
end

def g(o, x) = o.push(9, &x)
p g([1], C.new), $log
p g([2], nil), g([3], proc { }), g([4], :s)
[D.new, 5, "s"].each do |x|
  begin
    p g([1], x)
  rescue TypeError => e
    p [:TE, e.message]
  end
end

def fp(o, x, *a) = o.push(*a, &x)
o = [[1], "str"][ARGV.size]
$log.clear
p fp(o, C.new, 2), $log
[D.new, 5].each do |x|
  begin
    p fp([1], x, 2)
  rescue TypeError => e
    p [:TE, e.message]
  end
end

begin
  p [1].push(2, &D.new)
rescue TypeError => e
  p [:TE, e.message]
end
$log.clear
p [1].push(2, &C.new), [3].unshift(0, &C.new), [4].concat([5], &C.new), $log

# a String receiver, and a receiver or argument that is a call: the
# conversion runs after them
def gs(s, x) = s.concat("c", &x)
def ra = ($log << :recv; [1])
def a1 = ($log << :a1; 2)
def fr(x) = ra.push(a1, &x)
[C.new, D.new, 5].each do |x|
  $log.clear
  begin
    p gs("ab".dup, x), "xy".dup.prepend("z", &x), (+"ab").insert(1, "y", &x), fr(x), $log
  rescue TypeError => e
    p [:TE, e.message, $log]
  end
end
