# Struct.new and Data.define run a block given with &, as they do a literal one
body = proc { |k| puts "ran #{k.members}"; def twice = a * 2 }
Pair = Struct.new(:a, :b, &body)
p Pair.new(4, 5).twice, Pair.new(1, 2).b

n = 1
count = proc { |k| n += k.members.size; puts "n is #{n}" }
Three = Struct.new(:x, :y, :z, &count)
count.call(Pair)
p n

macros = proc { attr_accessor :extra; include Comparable; define_method(:next_a) { a + 1 }; def <=>(o) = a <=> o.a }
Rich = Struct.new(:a, &macros)
r = Rich.new(1)
r.extra = "e"
p r.extra, r.next_a, r < Rich.new(2)

# a Proc from elsewhere runs on the class
h = {hook: proc { |k| puts "hook #{k.members} #{self == k}" }}
Hooked = Struct.new(:a, &h[:hook])
Plain = Struct.new(:a, &h[:none])
$log = ->(k) { puts "log #{k.members}" }
Point = Data.define(:x, :y, &$log)
p Hooked.new(1).a, Plain.new(2).a, Point.new(x: 1, y: 2)

class Host
  shout = proc { def shout = name.upcase }
  User = Struct.new(:name, &shout)
end
puts Host::User.new("ann").shout

# in a method, where no block comes
def record(&b) = Struct.new(:a, &b)
p record.new(3).a

def doubled(v)
  b = proc { def twice = a * 2 }
  Struct.new(:a, &b).new(v).twice
end
p doubled(3), doubled("ab")
