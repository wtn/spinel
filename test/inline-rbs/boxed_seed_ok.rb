# A String, Array or Hash seed that a program subclass value reaches is a
# boxed slot. The compile, with or without --strict-rbs, takes the subclass
# values and values of the builtin there: the parameter, the return and the
# ivar hold them as CRuby does.
class BS < String; end
class BA < Array; end
class BH < Hash; end

#: (String) -> String
def take_string(s) = s.class.to_s

#: (Array[Integer]) -> String
def take_array(a) = a.class.to_s

#: (Hash[Symbol, Integer]) -> String
def take_hash(h) = h.class.to_s

#: (bool) -> String
def give(sub) = sub ? BS.new("x") : "y"

class Holder
  # @rbs @s: String

  def set_sub = (@s = BS.new("x"))
  def set_str = (@s = "y")
  def get = @s
end

p take_string(BS.new("x")), take_string("y")
p take_array(BA.new), take_array([1])
p take_hash(BH.new), take_hash({a: 1})
p give(true).class, give(false).class
h = Holder.new
h.set_sub
p h.get.class
h.set_str
p h.get.class
