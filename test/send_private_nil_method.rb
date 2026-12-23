# send and __send__ run a private or protected method of a reopened NilClass
# on a variable that is nil and otherwise holds a String, an Integer or a Float
class NilClass
  private def none = :none
  private def one(a) = [:one, a]
  private def rest(*a, k: 0) = [:rest, a, k]
  private def num = 7
  private def flo = 1.5
  private def str = "nil" + "!"
  private def yes = true
  private def hsh = {a: 1}
  private def show = puts("shown")
  protected def prot(a = 1) = a + 1
  def shared(a) = [:shared, a]
  # names a String, an Integer or a Float has too
  private def upcase = "NIL"
  private def +(other) = [:plus, other]
  private def round(*a) = [:round, a]
  private def abs = [:abs]
  private def beside(a) = [:nil, a]
  def floor(*a) = [:floor, a]
end

class Object
  private def beside(a) = [:object, a]
end

def text(i) = i > 0 ? "s" : nil
def int(i) = i > 0 ? 5 : nil
def float(i) = i > 0 ? 1.5 : nil

def try(label)
  puts "#{label}: #{yield.inspect}"
rescue NoMethodError => e
  puts "#{label}: #{e.message}"
end

def note(v) = (print v, " "; v)

[0, 1].each do |z|
  s = text(z)
  i = int(z)
  f = float(z)
  try("none") { [s.send(:none), s.__send__(:none)] }
  try("integer") { i.send(:none) }
  try("float") { f.send(:none) }
  try("one") { s.send(:one, note("a")) }
  try("integer one") { i.send(:one, note(2)) }
  try("splat") { s.send(:rest, *[1, 2], k: note(3)) }
  try("num") { s.send(:num) + 1 }
  try("flo") { i.send(:flo) * 2 }
  try("str") { f.send(:str) + "?" }
  try("yes") { s.send(:yes) ? 1 : 2 }
  try("hsh") { i.send(:hsh)[:a] }
  try("prot") { s.send(:prot, 4) }
  try("public") { s.send(:shared, 1) }
  try("string name") { s.send("one", 5) }
  try("safe") { s&.send(:none) }
  try("show") { s.send(:show); 1 }
  try("upcase") { s.send(:upcase) }
  try("plus") { [i.send(:+, 1), s.send(:+, "a")] }
  try("round") { [f.send(:round), i.send(:round)] }
  try("abs") { f.send(:abs) }
  try("floor") { f.floor }
  try("beside") { [s.send(:beside, 1), i.send(:beside, 2), f.send(:beside, 3)] }
  f.send(:round)
  i.send(:round)
  f.floor
  try("block") { s.send(:one, 1) { |x| x } }
end

%w[none one].each do |name|
  [0, 1].each do |z|
    s = text(z)
    i = int(z)
    try("computed #{name}") { name == "one" ? s.send(name, 1) : i.send(name) }
  end
end

def param(v) = v.send(:one, 1)
p param(nil)
try("param") { param("x") }

class Holder
  attr_accessor :text
  def run = @text.send(:one, 2)
end
holder = Holder.new
p holder.run
holder.text = "x"
try("ivar") { holder.run }
$text = text(0)
p $text.send(:one, 3)

# a plain call and public_send are still refused
s = text(0)
[-> { s.one(1) }, -> { s.public_send(:one, 1) }, -> { s.prot }].each do |l|
  puts((l.call rescue $!.class))
end
