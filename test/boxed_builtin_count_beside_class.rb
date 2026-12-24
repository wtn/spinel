# a builtin method that a class of the program has too: a builtin value of a type known only at run time still
# checks the count and the type of its arguments
def try
  p yield
rescue ArgumentError, TypeError, NoMethodError => e
  puts "#{e.class}: #{e.message}"
end

class Shape
  def gcd(*a) = [:shape, a]
  def digits(*a) = [:shape, a]
  def floor(*a) = [:shape, a]
  def even? = :shape
  def upcase(*a) = [:shape, a]
end

int = [13, :a].first
flo = [1.5, :a].first
str = ["xy", :a].first
sym = [:a, 1].first
shape = [Shape.new, 1].first

try { int.gcd }
try { int.gcd(4, 6) }
try { int.gcd(39) }
try { int.even?(1) }
try { int.floor(1, 2) }
try { flo.floor(1, 2) }
try { flo.gcd(3) }
try { shape.gcd }
try { shape.floor(1, 2) }
try { str.upcase }

# an argument that is no number, after the receiver's own NoMethodError
try { int.digits(:z) }
try { int.digits("7") }
try { int.digits(7) }
try { flo.digits(:z) }
try { int.floor(:z) }
try { flo.floor("w") }
try { sym.floor(:z) }
try { int.floor(-1) }

# the same where the class is NilClass, called, sent, and sent by a name computed at run time
class NilClass
  def abs(*a) = [:nil, a]
  def pow(*a) = [:nil, a]
  def chr(*a) = [:nil, a]
end

abs, pow = %i[abs pow]
none = [nil, 1].first
[int, none].each do |v|
  try { v.abs(2) }
  try { v.send(:abs, 2) }
  try { v.send(abs, 2) }
  try { v.public_send(pow) }
  try { v.pow(2) }
  try { v.chr(1, 2) }
end

# join with a number: a TypeError on an Array, no method on a number
arr = [[1, 2], 1].first
try { int.join(1) }
try { none.join(1) }
try { sym.join(1.5) }
hash = [{a: 1}, 1].first
func = [proc {}, 1].first
try { hash.join(1) }
try { func.join(1) }
try { arr.join(1) }
try { arr.join("-") }
