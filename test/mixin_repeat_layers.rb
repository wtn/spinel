# A module mixed in again with another one in front of it, or one that prepends a module of its own, runs once.
T = [1].size == 1

module Loud
  def go = "loud(" + super + ")"
end

module Soft
  def go = "soft(" + super + ")"
end

# brings Loud in front of itself
module Both
  prepend Loud
  def go = "both(" + super + ")"
end

class Base
  def go = "base"
end

# a module that prepends another, prepended twice in methods
class One < Base
  def go = "one(" + super + ")"
end
def one_first = One.prepend(Both)
def one_second = One.prepend(Both)
one_first
p One.new.go
one_second
p One.new.go, One.ancestors.take(4)

# the same, by the body and then by a method
class Two < Base
  prepend Both
  def go = "two(" + super + ")"
end
def two_again = Two.prepend(Both)
two_again
p Two.new.go

# included twice, in methods and under conditions
class Three < Base
  def go = "three(" + super + ")"
end
def three_first = Three.include(Both)
def three_second = Three.include(Both)
three_first
three_second
p Three.new.go

class Four < Base; end
class Four; include Both if T; end
class Four; include Both if T; end
p Four.new.go

# three includes, with another module between the first two
class Five < Base
  def go = "five(" + super + ")"
end
class Five; include Loud if T; end
class Five; include Soft if T; end
class Five; include Loud if T; end
p Five.new.go
class Five; include Loud if T; end
p Five.new.go, Five.ancestors.take(4)

# the first include does not run: the second puts the module in front
class Six < Base; end
class Six; include Loud if !T; end
class Six; include Soft if T; end
class Six; include Loud; end
p Six.new.go

# the first prepend does not run, and two more follow
class Seven < Base; end
class Seven; prepend Loud if !T; end
class Seven; prepend Soft; end
class Seven; prepend Loud if T; end
class Seven; prepend Loud; end
p Seven.new.go, Seven.new.respond_to?(:go)

# one that may not run and one that does, in one body
class Eight < Base
  prepend Both if T
  prepend Loud
end
class Nine < Base
  prepend Loud if !T
  prepend Both
end
class Ten < Base
  prepend Loud if T
  prepend Soft
  prepend Loud
end
class Eleven < Base
  include Loud if T
  include Soft
  include Loud
  def go = "eleven(" + super + ")"
end
class Twelve < Base
  include Both if T
  include Loud
  def go = "twelve(" + super + ")"
end
p Eight.new.go, Nine.new.go, Ten.new.go, Eleven.new.go, Twelve.new.go

# a module that prepends another, again in a later body; and an include behind a prepend that ran
module Front
  prepend Both
  def go = "front(" + super + ")"
end
class Thirteen < Base
  prepend Front if !T
end
class Thirteen
  prepend Loud if T
  prepend Loud
  prepend Front
end
class Fourteen < Base
  include Loud if !T
  prepend Loud
  include Soft
  include Loud
end
p Thirteen.new.go, Fourteen.new.go

# modules that mix in another under a condition of their own
module Cond
  prepend Loud if T
  def go = "cond(" + super + ")"
end
module Holds
  include Loud if T
  def go = "holds(" + super + ")"
end
module Pair
  prepend Loud
  prepend Holds if T
  def go = "pair(" + super + ")"
end
class Fifteen < Base
  prepend Cond if T
  def go = "fifteen(" + super + ")"
end
Fifteen.prepend(Cond)
class Sixteen < Base
  prepend Pair if T
end
Sixteen.prepend(Holds)
Sixteen.prepend(Pair)
p Fifteen.new.go, Sixteen.new.go
