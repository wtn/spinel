# forwarder called with no value and a value, def in another class (beside a def) 
class S; attr_reader :fmt; def initialize = (@fmt = :f0); end
class F
  def initialize(s) = (@s = s)
  def fmt(...) = @s.fmt(...)
end
f = F.new(S.new)
p f.fmt
begin
  p f.fmt(1)
rescue ArgumentError => e
  puts "AE #{e.message}"
end
begin
  p f.fmt(k: 2)
rescue ArgumentError => e
  puts "AE #{e.message}"
end
