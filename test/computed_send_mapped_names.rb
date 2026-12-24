# A send whose name comes from a list that a map builds: no literal of the program spells the name.
class Desk
  def aa = 1
  def bb = 2
  def AB = 3
  def ba = 4
  def ab(n = 0) = 5 + n
  def initialize = @names = %w[a b].map { |x| x + x }
  def first_name = send(@names[0])
  def each_name = @names.map { |m| send(m) }
end
def try
  p yield
rescue NoMethodError => e
  puts e.message
end
DOUBLED = %w[a b].map { |x| x * 2 }
desk = Desk.new
names = %w[a b].map { |x| x + x }
p desk.send(names[0]), desk.public_send(names.last)
p desk.send(DOUBLED[1]), desk.__send__(DOUBLED.first)
p desk.first_name, desk.each_name
upper = ["ab"].map(&:upcase)
p desk.send(upper[0])
turned = %w[ab ba].map { |x| x.reverse }
turned.each { |m| p desk.send(m) }
%w[a b].zip(%w[b a]).map { |x, y| x + y }.each { |m| p desk.public_send(m) }
filled = []
%w[a b].each { |x| filled << x + x }
p filled.map { |m| desk.send(m) }
joined = %w[a z].map { |x| [x, "b"].join }
p desk.send(joined[0], 10)
try { desk.send(joined[1]) }
kept = %w[aa bb].select { |x| x.reverse == "aa" }
p desk.send(kept[0])
