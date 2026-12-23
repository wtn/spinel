# A yielding method of a reopened NilClass, called with a block on a variable
# that may be nil. No call here has a literal nil as its receiver.
class NilClass
  def one = yield(3)
  def two(a, b = 2) = yield(a, b)
  def given = block_given? ? yield : :none
  def text = yield("n") + "!"
  def each_up(n)
    i = 0
    while i < n
      yield i
      i += 1
    end
    self
  end
  def pass(&b) = one(&b)
end

class Thing
  def initialize(v) = @v = v
  def own = yield(@v)
end

class NilClass
  def own = yield(:nil)
end

def string(i) = i > 0 ? "s" : nil
def integer(i) = i > 0 ? 5 : nil
def float(i) = i > 0 ? 1.5 : nil
def array(i) = i > 0 ? [1] : nil
def hash_of(i) = i > 0 ? {a: 1} : nil
def symbol(i) = i > 0 ? :s : nil
def thing(i) = i > 0 ? Thing.new(4) : nil

def try(label)
  puts "#{label}: #{yield}"
rescue NoMethodError => e
  puts "#{label}: #{e.message.sub(/#<.*>/, "obj")}"
end

[0, 1].each do |z|
  s = string(z)
  i = integer(z)
  f = float(z)
  a = array(z)
  h = hash_of(z)
  y = symbol(z)
  o = thing(z)
  try("string") { s.one { |q| q + 1 }.to_s }
  try("integer") { i.one { |q| q + 1 }.to_s }
  try("float") { f.one { |q| q * 2 }.to_s }
  try("array") { a.one { |q| [q] }.to_s }
  try("hash") { h.one { |q| q }.to_s }
  try("symbol") { y.one { |q| q }.to_s }
  try("object") { got = nil; o.one { |q| got = q }; got.to_s }
  try("own") { o.own { |q| q }.to_s }
  try("two") { s.two(1) { |q, r| q + r }.to_s }
  try("send") { s.send(:one) { |q| q + 5 }.to_s }
  try("public_send") { i.public_send(:one) { |q| q + 6 }.to_s }
  try("no block") { s.given.to_s }
  try("given") { s.given { :yes }.to_s }
  try("text") { s.text { |q| q * 2 }.to_s }
  try("safe") { (s&.one { |q| q }).to_s }
  try("block arg") { b = proc { |q| q + 7 }; s.one(&b).to_s }
  try("pass") { i.pass { |q| q + 8 }.to_s }
  seen = []
  try("each_up") { f.each_up(3) { |q| seen << q }.inspect }
  p seen
  try("break") { s.each_up(9) { |q| break q if q == 2 }.to_s }
end

def returns(v)
  v.one { |q| return [:returned, q] }
  :end
end

def nested(v)
  pairs = []
  v.each_up(2) { |a| v.each_up(2) { |b| next if b == 0; pairs << [a, b] } }
  pairs
end

def raises(v)
  v.one { |q| raise ArgumentError, "at #{q}" }
rescue ArgumentError => e
  e.message
end
p returns(string(0)), returns(integer(0)), nested(string(0)), raises(float(0))

def param(v) = v.one { |q| q + 1 }
p param(nil)
try("param") { param("x").to_s }

class Holder
  attr_accessor :v
  def run = @v.one { |q| q + 1 }
end
holder = Holder.new
p holder.run
holder.v = "x"
try("ivar") { holder.run.to_s }
