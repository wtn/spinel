# A US-ASCII String keeps its encoding through Marshal
class Sub < String; end
class Own
  attr_reader :s
  def initialize(s) = @s = s
  def _dump(_limit) = @s
  def self._load(s) = new(s)
end
class Failure < StandardError; end

def copy(x) = Marshal.load(Marshal.dump(x))

a = "ab".dup.force_encoding("US-ASCII")
p Marshal.dump(a)
p Marshal.dump("a".encode("US-ASCII"))
p Marshal.dump([a, a, a.dup, "u", "b".b])
p Marshal.dump({ a => a })
p Marshal.dump(Sub.new(a))
p Marshal.dump(Own.new(a))
p Marshal.dump(Failure.new(a))

p copy(a), copy(a).encoding, copy(a) == "ab"
p copy([a, "é", "b".b]).map(&:encoding)
p copy(Sub.new(a)).encoding, copy(Sub.new("é")).encoding, copy(Sub.new("b".b)).encoding
p copy(Own.new(a)).s.encoding

bad = "a\xFF".dup.force_encoding("US-ASCII")
p copy(bad), copy(bad).encoding, copy(bad).valid_encoding?

# a String grown past ASCII after the load is UTF-8
s = copy(a)
s << "é"
p s, s.encoding

# the name of an encoding, and a bare record
p Marshal.load("\x04\bI\"\x06a\x06:\rencoding\"\rUS-ASCII".b).encoding
p Marshal.load("\x04\bI\"\x06a\x06:\rencoding\"\x0FASCII-8BIT".b).encoding
p Marshal.load("\x04\b\"\x06a".b).encoding

a.instance_variable_set(:@note, 1)
p Marshal.dump(a), copy(a).encoding, copy(a).instance_variable_get(:@note)
p Marshal.load(Marshal.dump(a), freeze: true).encoding
