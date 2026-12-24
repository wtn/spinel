# The value of a `class << self` body that ends in a write of a literal
class K; end
v = (class << K
  @iv = 9
end)
p v

w = (class << K
  def x = 0
  x = :s
end)
p w

r = (class << K
  @iv = 5
rescue TypeError
  8
end)
p r

e = (class << K
  raise "q"
  @iv = 1
rescue
  @iv = 2
end)
p e
p K.x
