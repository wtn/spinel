# A computed send inside Delegator of a name Kernel has privately reaches
# the delegate's public method of that name.
require "delegate"

module Tryable
  def try(*args, &b) = public_send(*args, &b)
  def try_bang(*args, &b) = __send__(*args, &b)
end
class Delegator; include Tryable; end

class Tool
  def rand = 4
  def select = yield(5)
end

w = SimpleDelegator.new(Tool.new)
p w.try(:rand)
p w.try(:select) { |a| a + 1 }
p w.try_bang(:rand)
p w.try_bang(:select) { |a| a + 2 }

a = SimpleDelegator.new([1, 2, 3])
p a.try(:select) { |e| e > 1 }
p a.try_bang(:select) { |e| e > 2 }
p a.try(:size)
p a.public_send(:select) { |e| e < 3 }
