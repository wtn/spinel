# An === that a prepended module gives TrueClass answers for a true receiver.
module Loose
  def ===(other) = other == :loose
end
class TrueClass
  prepend Loose
end
p true === :loose, true === :tight, false === :loose
