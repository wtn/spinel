# A builtin mutator's `&x` on a typed Array or String converts in a program
# that also has an unrelated method_missing, an Array method_missing and a
# class with its own push: Array#push and String#concat always answer, so
# none of them takes the call.
$log = []
class C
  def to_proc = ($log << :to_proc; proc { |v| v })
end
class D
  def to_proc = 5
end
class Ghost
  def method_missing(n, *a) = [:ghost, n]
  def respond_to_missing?(*) = true
end
class Array
  def method_missing(n, *a) = [:amm, n]
end
class Own
  def initialize = @a = []
  def push(*v, &b) = (@a.push(*v); @a)
end
def t = (yield) rescue [:TE, $!.message]
p Ghost.new.zap, Own.new.push(1)
[C.new, D.new, 5].each do |x|
  $log.clear
  p [t { [1].push(2, &x) }, t { [1].unshift(0, &x) }, t { "ab".dup.concat("c", &x) }, $log.dup]
end
