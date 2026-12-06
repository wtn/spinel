def t
  r = yield
  p r
rescue ArgumentError => e
  puts "AE #{e.message}"
rescue NoMethodError => e
  puts "NME #{e.name}"
end

# block-taking forwarder (yields to forwarded block) via alias of def
class S
  def each_line(n = 1) = (n.times { |i| yield i }; n)
  alias el each_line
  attr_reader :n
  def initialize = (@n = 4)
end
class F
  def initialize(s) = (@s = s)
  def el(...) = @s.el(...)
  def n(...) = @s.n(...)
end
f = F.new(S.new)
acc = []
t { f.el(3) { |i| acc << i } }
p acc
t { f.n { :ignored } }
t { f.n(*[]) }
t { f.n(*[1]) }
