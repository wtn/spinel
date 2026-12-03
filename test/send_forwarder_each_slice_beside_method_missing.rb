# each_slice and each_cons with no block through a forwarder `o.__send__(n,
# *a, &b)`, in a program with a class that has a method_missing: the call
# returns the windows' Enumerator, for an Array, a Hash and a Range.

class Hook
  def method_missing(n, *a, &b) = [:hook, n, a]
end
def fwd(o, n, *a, &b) = o.__send__(n, *a, &b)

vals = [[3, 1, 2], { a: 3, b: 1 }, 1..4]
vals.each_index do |i|
  o = vals[i]
  p fwd(o, :each_slice, 2).to_a, fwd(o, :each_cons, 2).to_a
  p fwd(o, :each_slice, 2).map(&:size)
end
p fwd(Hook.new, :each_slice, 2)
