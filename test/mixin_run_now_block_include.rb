# An include in a block a class or module body hands to a method of its own
# that runs the block before it answers: the module is an ancestor once the
# block has run.
module X
  def x = :x
end

module M
  def self.now = yield
  p include?(X)
  now { include X }
  p include?(X)
end
p M.include?(X)

class K
  def self.now = yield
  now { include X }
  p include?(X)
end
p K.new.x
p K.ancestors.include?(X)
p K.new.is_a?(X)
