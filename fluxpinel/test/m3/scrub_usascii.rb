# String#scrub of a US-ASCII String, with an argument and with a block: each high byte is replaced, US-ASCII is kept
def t; r = yield; p [r, r.encoding.to_s]; rescue => e; p [e.class, e.message]; end
u = "a\xffb".dup.force_encoding("US-ASCII")
a = "abc".dup.force_encoding("US-ASCII")
t { u.scrub("\xfe".b) }
t { u.scrub("x".b) }
t { u.scrub("!".dup.force_encoding("US-ASCII")) }
t { u.scrub("\xfe".dup.force_encoding("US-ASCII")) }
t { u.scrub("") }
t { a.scrub("é") }
t { a.scrub("\xfe") }
t { a.scrub { "é" } }
t { u.scrub { "é" } }
t { u.scrub { "\xfe".b } }
t { "\xff".dup.force_encoding("US-ASCII").scrub("") }
t { u.scrub("\xfe") }
t { u.scrub }
t { a.scrub }
t { u.scrub { |b| b.bytesize.to_s } }
t { a.scrub { "?" } }
t { "a\xc3\xa9".dup.force_encoding("US-ASCII").scrub { |b| "<#{b.bytes}>" } }
v = u.dup; v.scrub!; t { v }
v = u.dup; v.scrub!("_"); t { v }
v = u.dup; v.scrub! { "-" }; t { v }
x = [u, 1][0]; t { x.scrub }; t { x.scrub("+") }
t { "a\xffb".scrub }
t { "a\xffb".b.scrub }
t { "é".scrub }
20.times { |i| s = ("ab\xff" * i).dup.force_encoding("US-ASCII"); raise "bad #{i}" unless s.scrub("..") == "ab.." * i && s.scrub == "ab?" * i }
t { :done }
w = "café".dup.force_encoding("US-ASCII")
t { w.scrub }
t { u.scrub.bytes }
f = "a\xffb\xe9".dup.force_encoding("US-ASCII")
t { f.scrub { "é" } }
t { f.scrub { |b| f << "x"; "?" } }
t { f.scrub!(&:inspect) }
t { f.scrub! { raise "not reached" } }
