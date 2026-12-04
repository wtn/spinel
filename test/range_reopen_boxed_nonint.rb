# spinel: not-cruby -- CRuby runs the reopened methods on each Range; Spinel runs them on an Integer Range and raises NotImplementedError for the others
# A method the program defines in Range has a body for an Integer Range
# alone: a boxed Range of Strings, Floats or Times reaching it raises
# NotImplementedError saying so, as the typed call is refused at compile
# time, where it raised NoMethodError or ran the builtin's method. An
# Integer Range runs it, and a builtin method of Range answers each kind.
class Range
  def each(&b) = [:re, self.begin, self.end]
  def count_up = [:cu, self.begin]
end

def t
  p yield
rescue NotImplementedError => e
  p e.message
end

k = ARGV.size
t0 = Time.at(0)
v = [1..3, "a".."c", 1.5..2.5, t0..(t0 + 1)]
4.times do |i|
  x = v[(k + i) % 4]
  t { x.each { |e| e } }
  t { x.count_up }
  t { x.exclude_end? }
end
