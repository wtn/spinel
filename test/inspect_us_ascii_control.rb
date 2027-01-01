# String#inspect of a US-ASCII String writes its control characters in hex, as for a binary one
def t(n); r = yield; puts "#{n} #{r.inspect}"; rescue Exception => e; puts "#{n} !#{e.class}: #{e.message}"; end
t(1) { "a\u0001\x7f\0\e\n\"\#{x}".encode("US-ASCII") }
t(2) { (+"\0\x01").force_encoding("US-ASCII") }
t(3) { (+"\xff\0").force_encoding("US-ASCII") }
t(4) { ["\0".encode("US-ASCII"), "\0", "\0".b] }
t(5) { "\0".encode("US-ASCII").to_sym }
t(6) { { "\x7f".encode("US-ASCII") => "\x02".encode("US-ASCII") } }
t(7) { "\0".encode("US-ASCII").dup << "\x01" }
t(8) { Marshal.load(Marshal.dump("\0".encode("US-ASCII"))) }
t(9) { "%p" % ["\x01".encode("US-ASCII")] }
t(10) { "a\0".encode("US-ASCII").freeze }
t(11) { "a\0".encode("US-ASCII").chars }
t(12) { "a\0b".encode("US-ASCII").split("a") }
t(13) { "a\0b".encode("US-ASCII").dump }
t(16) { RuntimeError.new("\0".encode("US-ASCII")).message }
t(17) { s = +"\0".encode("US-ASCII"); s << "é"; s }
t(18) { "\0".encode("US-ASCII").encode("UTF-8") }
