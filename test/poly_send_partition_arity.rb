# partition sent by a runtime name with a wrong count, to a value that is a
# String in one call and an Array, a Hash or a Range in another: a String
# takes one separator and an Enumerable none, and the ArgumentError names
# the count of the receiver's own.
def snd(o, m, *a, &b) = o.__send__(m, *a, &b)
def psnd(o, m, *a, &b) = o.public_send(m, *a, &b)
def t = (yield) rescue [$!.class, $!.message]

names = [:partition, :rpartition]
vals = ["hello", [1, 2, 3, 4], { a: 1 }, (1..4)]
p t { psnd(vals[0], names[0]) }
p t { snd(vals[0], names[0]) { |x| x } }
p t { snd(vals[0], names[0], "l", "l") }
p t { snd(vals[0], names[1], "l", "l") }
p t { snd(vals[1], names[0], 1) { |x| x } }
p t { snd(vals[1], names[0], 1, 2) { |x| x } }
p t { snd(vals[2], names[0], 1, 2) { |k, v| v } }
p t { snd(vals[3], names[0], 1, 2) { |x| x } }
p t { snd(vals[0], names[0], "ll") }
p t { snd(vals[1], names[0]) { |x| x.odd? } }
p t { psnd(vals[3], names[0]) { |x| x < 3 } }

# rpartition is String's alone: another receiver's is a NoMethodError at any
# count, not an ArgumentError.
p t { psnd(vals[1], names[1]) }
p t { snd(vals[2], names[1], "l", "l") { |x| x } }
p t { psnd(vals[3], names[1], "l") }
p t { psnd(vals[0], names[1], "l") }

# The NoMethodError describes the receiver as a failed call's does.
others = [nil, true, String, 4]
p t { psnd(others[0], names[1]) }
p t { psnd(others[1], names[1], "l", "l") }
p t { psnd(others[2], names[1]) }
p t { psnd(others[3], names[1]) }
