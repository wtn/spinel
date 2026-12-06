# A computed send that forwards the method's own block parameter
# (`public_send(*args, &block)`, ActiveSupport's Object#try) called without a
# block reaches the builtin classes' methods, and with a block runs it
class Object
  def try1(*args, &block) = public_send(*args, &block)
  def try2(*args, &block) = send(*args, &block)
  def try3(*args, &block) = __send__(*args, &block)
  def try5(*args, &block) = respond_to?(args.first) ? public_send(*args, &block) : nil
end

p 5.try1(:to_s), "x".try1(:upcase), [3, 1].try1(:sort), (1..3).try1(:sum)
p 5.try2(:succ), "ab".try2(:size), :abc.try2(:length)
p 5.try3(:to_s), [1, 2].try3(:first)
p [3, 1].try1(:map) { |v| v + 1 }
p [3, 1].try2(:sort_by) { |v| v }
p [3, 1].try3(:reject) { |v| v > 1 }
p 5.try5(:to_s), 5.try5(:nope), [2, 1].try5(:sort), [1].try5(:map) { |v| v + 1 }

# a block variable that is not the method's own block parameter, and a block
# parameter that the method assigns, are sent as written
class Greeter
  def greet(x = nil) = block_given? ? yield(x.to_s) : "hi #{x}"
  def self_via(pr, *args) = public_send(*args, &pr)
  def reassigned(*args, &block)
    block = proc { |v| v.to_s * 2 } if args.size > 1
    public_send(*args, &block)
  end
end
g = Greeter.new
pr = proc { |s| s.upcase }
p g.self_via(pr, :greet, "a")
p g.self_via(nil, :greet, "b")
p g.reassigned(:greet, 1)
p g.reassigned(:greet, 1) { |s| "blk#{s}" }
p g.reassigned(:greet) { |s| "blk#{s}" }
