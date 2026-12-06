# the rewritten forwarder called only with a value (one call site)
class S; attr_accessor :fmt; def initialize = (@fmt = :f0); end
class F
  def initialize(s) = (@s = s)
  def fmt(...) = @s.fmt(...)
end
begin
  p F.new(S.new).fmt(1)
rescue ArgumentError => e
  puts "AE #{e.message}"
end
