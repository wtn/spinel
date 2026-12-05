# An autoload registered in a program that sends computed names: with a
# block, a splat, keywords, several arguments or `...`. Such a send defines a
# method only by taking the name of a method that makes methods, and none of
# those is spelled in this program, so the autoload is registered as it is
# without it.
$LOAD_PATH.unshift File.join(__dir__, "autoload_computed_send")
require_relative "autoload_computed_send/acs"

class Svc
  def run(a, b) = a + b
  def blk(x) = yield(x)
  def kw(a:, b: 2) = a * b
  def many(a, b, c, d) = [a, b, c, d].sum
  def fwd(...) = many(...)
end

s = Svc.new
names = %i[run blk kw many fwd]
p s.public_send(names[0], 1, 2)
p s.__send__(names[1], 5) { |x| x * 3 }
args = [4]
p s.send(names[1], *args) { |x| x + 1 }
p s.send(names[2], a: 3)
p s.public_send(names[3], 1, 2, 3, 4)
p s.send(names[4], 1, 2, 3, 4)
p Acs.store
