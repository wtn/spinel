# A module whose method a define_method makes and a later opening defines
# again: a call between the two runs the first, through a prepend, an include
# and an extend.
module Ahead
  define_method(:e) { [2, super()] }
end
class Prepends
  def e = 3
end
class Prepends
  prepend Ahead
end
class Below < Prepends
  def e = [:below, super]
end
def ask(o) = o.e
p Prepends.new.e, ask(Prepends.new), Below.new.e
module Ahead
  def e = [4, super]
end
p Prepends.new.e, ask(Prepends.new), Below.new.e
module Ahead
  define_method(:e) { |a = 5| [a, super()] }
end
p Prepends.new.e, Prepends.new.e(6), Below.new.e

module Mixed
  define_method(:e) { @seen = 1; [2, @seen] }
end
class Includes; end
class Includes
  include Mixed
end
p Includes.new.e, Includes.new.send(:e), [Includes.new].map(&:e)
module Mixed
  def e = [4, @seen]
end
p Includes.new.e, Includes.new.send(:e), [Includes.new].map(&:e)

module Side
  count = 7
  define_method(:e) { count += 1 }
end
class Extends
  def self.f = e
end
Extends.extend(Side)
p Extends.e, Extends.f
module Side
  def e = "four"
end
p Extends.e, Extends.f
