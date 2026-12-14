# A call that a run-time visibility edit may close is emitted twice, opened
# and in its own form; its arguments are held in temps where they hold such
# a call, so a chain of them nested in arguments emits each once. Before,
# each level doubled the C (2^n forms for n levels).
class Vec
  attr_reader :n
  def initialize(n) = @n = n
  def plus(o) = Vec.new(n + o.n)
  alias_method :+, :plus
  def self.hide(name) = private(name)
end
Vec.hide(:+) if ARGV.size > 5
x = Vec.new(1)
p((x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x + (x))))))))))))))))))).n)
y = Vec.new(2)
p((y + (puts("arg"); y + y)).n)
