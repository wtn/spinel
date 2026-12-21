# A bare super from a String subclass's method that takes (*, **, &block) into
# the builtin: the arguments go on as `super(*, **)` spells them, with and
# without a block.
class Buf < String
  def gsub!(*, **, &block)
    @unsafe = true
    if block
      super(*, **) { |*params| block.call(*params) }
    else
      super
    end
  end

  def unsafe? = @unsafe
end
b = Buf.new("a-b-c")
b.gsub!("-", "+")
p b, b.unsafe?
b.gsub!(/[a-c]/) { |m| m.upcase }
p b

# the same bare super into Array#push: an empty ** passes nothing
class Pusher < Array
  def push(*, **) = super
end
class BlockPusher < Array
  def push(*, **, &b) = super
end
p Pusher.new([1]).push(2), BlockPusher.new([1]).push(2, 3)
