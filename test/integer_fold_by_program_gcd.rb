# A fold by the program's own Integer#gcd beside a builtin that calls gcd.
class Integer
  def fdiv(o) = 1.25
  def gcd(a, b = 2) = a
end
p [-7, 12].reduce(:gcd)
p (2**70).gcdlcm(2**70)
p 0.gcd(nil)
