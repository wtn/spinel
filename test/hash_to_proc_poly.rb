# Hash#to_proc on a Hash read out of a container: the Proc is a lambda of one
# key that reads the Hash, answering its default for a key it does not hold
class W
  def initialize(o) = @o = o
  def run(name, key) = @o[name].to_proc.call(key)
  def proc_of(name) = @o[name].to_proc
end

w = W.new({ a: { "x" => 1, "y" => 2 }, b: { 1 => "one", 2 => "two" }, c: { s: 1.5 }, d: Hash.new(0), e: { "k" => [1] } })
p w.run(:a, "x")
p w.run(:a, "z")
p w.run(:a, :x)
p w.run(:b, 2)
p w.run(:b, 3)
p w.run(:c, :s)
p w.run(:d, "any")
p w.run(:e, "k")
pr = w.proc_of(:b)
p pr.lambda?
p pr.arity
begin
  pr.call(1, 2)
rescue ArgumentError => e
  p e.class
end
p w.proc_of(:a).call("y")
p W.new({ k: { "a" => 1 } }).run(:k, "a")
