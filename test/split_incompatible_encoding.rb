# split with a String separator raises CompatibilityError where the String and
# the separator both have high bytes and are not of one encoding.
def try
  p yield
rescue => e
  puts "#{e.class}: #{e.message}"
end

text = "h\u00e9llo"
bytes = "h\xE9llo".b
try { text.split("\xA9".b) }
try { text.split("\u00e9".b) }
try { text.b.split("\u00e9") }
try { bytes.split("\u00e9") }
try { text.split("\xFF".b, 2) }
try { text.split("\xFF".b, -1) }
try { text.split("\xFF".b, 0) }
try { bytes.split("\u00e9", 3) }
try { text.split("\xFF".b) { |part| p part } }
mixed = [text, 1]
try { mixed[0].split("\xFF".b) }

# one side of ASCII bytes only, or the same encoding
try { text.split("l".b) }
try { text.split("".b) }
try { text.split(" ".b) }
try { bytes.split("\xE9".b) }
try { bytes.split("l", 2) }
try { "a,b".split("\xE9".b) }
try { "".split("\xE9".b) }
try { "a,b".b.split("\u00e9", -1) }
try { text.split("\u00e9") }

# a limit of 1 reads neither
try { text.split("\xFF".b, 1) }

# an invalid String or separator is reported first
try { "h\xFF".split("\xE9".b) }
try { text.b.split("\xFF") }
