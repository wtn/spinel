class S; attr_accessor :fmt; def initialize = (@fmt = :f0); end
s = S.new
begin
  p s.fmt(1)
rescue ArgumentError => e
  puts "AE #{e.message}"
end
a = [1]
begin
  p s.fmt(*a)
rescue ArgumentError => e
  puts "AE #{e.message}"
end
def g(*a, **k, &b) = S.new.fmt(*a, **k, &b)
begin; p g(1); rescue ArgumentError => e; puts "AE #{e.message}"; end
p g
k = {z: 1}
none = []
def h(*a, **k) = S.new.fmt(*a, **k)
begin; p h(z: 1); rescue ArgumentError => e; puts "AE #{e.message}"; end
begin; p S.new.fmt(**k); rescue ArgumentError => e; puts "AE #{e.message}"; end
p S.new.fmt(*none)
p S.new.fmt(*none, **{})
