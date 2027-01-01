# Integer#lcm, #gcdlcm and #fdiv keep the builtin gcd where the program defines its own.
p 12.lcm(8)

class Integer
  def gcd(other) = 99
end

p 12.gcd(8), 12.lcm(8), 12.gcdlcm(8)
p 4.lcm(-6), (2**70).lcm(6), 12.lcm(2**70)
p [4, 6, 10].map { |i| i.lcm(15) }
p (2**60).fdiv(2**59 + 2)

def both(a, b) = [a.gcd(b), a.lcm(b)]
p both(4, 6)

class Integer
  def lcm(other) = 77
end

p 12.lcm(8), 12.gcdlcm(8), both(4, 6)
begin
  12.gcdlcm(1.5)
rescue TypeError => e
  p e.message
end
