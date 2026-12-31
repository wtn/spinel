# An Integer from 128 to 255 appended to a US-ASCII String is one byte, and the
# String is then ASCII-8BIT; one past 255 raises RangeError.
def show(label)
  s = yield
  puts "#{label}: #{s.bytes} #{s.encoding}"
rescue => e
  puts "#{label}: #{e.class}: #{e.message}"
end

def ascii(text = "ab") = text.dup.force_encoding("US-ASCII")

[65, 127, 128, 233, 255, 256, 0x3042, 0xD800, 0x110000, -1].each do |n|
  show("<< #{n}") { ascii << n }
  show("concat #{n}") { ascii.concat(n) }
end
show("empty") { ascii("") << 233 }
show("chain") { ascii << 233 << "c" << 234 }
show("each") { s = ascii; [233, "c", 65].each { |x| s << x }; s }
show("then text") { ascii << 233 << "é" }
show("same bytes") { s = ascii; s << 233; p s == "ab\xE9".b, s.length; s }

s = ascii
begin
  s << 256
rescue RangeError => e
  puts e.message
end
p s, s.encoding

[233, 256, -1].each do |n|
  show("frozen << #{n}") { s = ascii; s.freeze; s << n }
  show("frozen concat #{n}") { s = ascii; s.freeze; s.concat(n) }
  show("frozen concat two #{n}") { s = ascii; s.freeze; s.concat(65, n) }
end

# concat reads an Integer in the encoding its operands so far leave
show("two") { ascii.concat(233, 234, "c") }
show("late") { ascii.concat(65, 256) }
show("after text") { ascii.concat("é", 233) }
show("before text") { ascii.concat(233, "é") }
show("splat") { ascii.concat(*[233, "c"]) }
show("splat after text") { ascii.concat(*["é", 233]) }
mixed = [1, "é", 233]
["US-ASCII", "BINARY", "UTF-8"].each do |enc|
  show("boxed #{enc}") { "ab".dup.force_encoding(enc).concat(mixed[1], 233) }
  show("boxed integer #{enc}") { "ab".dup.force_encoding(enc).concat("é", mixed[2]) }
end
