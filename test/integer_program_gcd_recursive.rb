# A program's own recursive Integer#gcd is called on a Bignum too, and is there for respond_to?, beside the builtin lcm.
class Integer
  def gcd(o)
    o.gcd(self % o)
  end
end
def try
  yield
rescue => e
  "#{e.class} #{e.message}"
end

p 8.respond_to?(:gcd)
puts try { [-12, -12].inject { |x, y| x.lcm(y) } }
puts try { 12.public_send(:gcd, 8) }
puts try { (2**64 + 8).lcm(1.5) }
puts try { 1.lcm(1.5) }
puts try { [1, 1].reduce(:gcd) }
