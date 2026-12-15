# An include in a block a class body stores and runs later through the
# stored Proc: the module is an ancestor only once the block has run.
module X
  def x = :x
end

class L
  def self.keep(&b) = (@b = b)
  def self.run = @b.call
  keep { include X }
  p include?(X)
  run
  p include?(X)
end
p L.new.x
p L.new.is_a?(X)
