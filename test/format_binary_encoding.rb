# String#% and format take the encoding of a binary format String, and a
# binary argument with bytes past ASCII makes the result binary; a UTF-8
# format with such bytes cannot take it.
b = "ab\xFFcd".b
def enc(x) = x.encoding.to_s

puts enc("%s" % b), enc(b % []), enc("%s-%s" % [b, "x"]), enc(format("%s", b))
puts enc("%5s" % b), enc("%p" % [b]), enc("%d%s" % [1, b]), enc("%s".b % "a")
puts enc("%s" % "é".b), enc("%s".b % 12), enc("%d".b % 12), enc("%.3f".b % 1.5)
puts enc("%s" % "x"), enc("%s" % :sym), enc("é%s" % "x")
puts enc(sprintf("%s".b, "a")), enc(sprintf("%s".b, "a".b))
begin
  "é%s" % b
rescue Encoding::CompatibilityError => e
  puts e.class, e.message
end
puts ("%s" % b).bytes.inspect, ("%s".b % "é").bytes.inspect
