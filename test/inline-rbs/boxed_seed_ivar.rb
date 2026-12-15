# spinel: not-cruby -- a compile-time refusal
# A String ivar seed boxed for a subclass value refuses an Integer written
# to it, with or without --strict-rbs, as the typed slot does.
class BS < String; end

class Holder
  # @rbs @s: String

  def set_sub = (@s = BS.new("x"))
  def set_int = (@s = 5)
end

h = Holder.new
h.set_sub
h.set_int
