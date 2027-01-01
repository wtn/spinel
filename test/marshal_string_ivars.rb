# the instance variables of a String, in its own record and in that of a _dump
def iv(s, h)
  h.each { |k, v| s.instance_variable_set(k, v) }
  s
end
def show(s) = [s, s.encoding, s.instance_variables.map { |n| [n, s.instance_variable_get(n)] }]
def copy(x) = Marshal.load(Marshal.dump(x))

class Dumped
  def initialize(s) = @s = s
  def _dump(level) = @s
  def self._load(s) = new(s)
  attr_reader :s
end

p Marshal.dump(iv("abc".dup, { :@foo => 7 }))
p Marshal.dump(Dumped.new(iv("abc".dup, { :@foo => 7, :@bar => "x" })))
p Marshal.dump(Dumped.new(iv("abc".b, { :@foo => 7 })))
p Marshal.dump(Dumped.new("abc".b))
p show(copy(iv("a".b, { :@a => [1, "x"], :@b => { k: 1 } })))
p show(copy(Dumped.new(iv("a".dup.force_encoding("US-ASCII"), { :@a => nil }))).s)

# one String written twice, one that holds itself, and links past a _dump
x = iv("s".dup, { :@a => "t" })
r = copy([x, x])
p r[0].equal?(r[1]), show(r[1])
me = "me".dup
iv(me, { :@me => me })
q = copy(me)
p q.instance_variable_get(:@me).equal?(q)
p Marshal.dump(Dumped.new(me))
d = Dumped.new(iv("q".dup, { :@d => "str", :@e => 1.5 }))
p Marshal.dump([d, "str", d])
l = copy([d, "str", d])
p l[0].equal?(l[2]), l[1], show(l[2].s)

# with a proc, with freeze: and inside other objects
p show(Marshal.load(Marshal.dump(iv("a".dup, { :@a => "b" })), proc { |o| o == "b" ? "z" : o }))
f = Marshal.load(Marshal.dump(iv("a".dup, { :@a => [1] })), freeze: true)
p show(f), f.frozen?, f.instance_variable_get(:@a).frozen?
p show(copy({ "v" => iv("v".dup, { :@a => 1 }) })["v"])
p Marshal.dump(StandardError.new(iv("m".dup, { :@a => 1 })))
begin
  Marshal.dump(iv("a".dup, { :@a => [1] }), 1)
rescue ArgumentError => e
  puts e.message
end
