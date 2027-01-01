# A MatchData method on a match that failed is NilClass's: NoMethodError for
# what nil does not have, after the arguments have run.
def try
  p yield
rescue NoMethodError => e
  puts e.message
end

m = "xy".match(/a(?<n>b)/)
try { m[1] }
try { m[:n] }
try { m["n"] }
try { m[0, 1] }
try { m[0..1] }
try { m.size }
try { m.length }
try { m.begin(0) }
try { m.end(0) }
try { m.offset(0) }
try { m.pre_match }
try { m.post_match }
try { m.captures }
try { m.names }
try { m.named_captures }
try { m.string }
try { m.regexp }
try { m.values_at(1) }
try { m.deconstruct_keys([:n]) }
try { m[(print "argument "; 1)] }
try { [m.to_a, m.to_s, m.inspect, m.nil?, m == nil, m&.size] }

try { "xy".match(/a(b)/)[1] }
try { /a(b)/.match("q").captures }
try { Regexp.last_match[1] }
try { $~[0] }

begin
  m.size
  puts "not raised"
rescue NoMethodError => e
  puts e.message
end

class Line
  def initialize(s)
    @m = s.match(/(\d)/)
  end

  def digit = @m[1]
  def before = @m.pre_match
end
try { Line.new("a1").digit + Line.new("b2").before }
try { Line.new("a").digit }
try { Line.new("a").before }

def first(s) = s.match(/(\d)/)[1]
try { first("x7") }
try { first("x") }

def guarded(s)
  m = s.match(/(\d)/)
  return :none unless m
  m[1]
end
p guarded("x7"), guarded("x")

s = "a1b2"
while (m = s.match(/\d/))
  print m[0], " "
  s = m.post_match
end
puts

class NilClass
  def size = 7
  def <=>(other) = :mine
end
none = "xy".match(/z/)
p none.size, "xy".match(/x/).size
