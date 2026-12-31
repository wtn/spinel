# scrub and scrub!: a nil replacement is the default, a replacement is read
# only when a byte is invalid, a replacement beside a block is an error, and
# a US-ASCII String is scrubbed as US-ASCII in the block form too
def show
  r = yield
  p r.is_a?(String) ? [r, r.encoding, r.bytes] : r
rescue FrozenError => e
  p e.class
rescue => e
  p [e.class, e.message]
end

def ascii(s) = s.dup.force_encoding("US-ASCII")

["ab", "a\xffb\xc3", "é", "a\xffb".b, ascii("ab"), ascii("a\xffb"), ascii("\xc3\xa9"), ""].each do |s|
  show { s.scrub(nil) }
  show { s.scrub(1) }
  show { s.scrub("\xfe") }
  show { s.scrub("é") }
  show { s.scrub("r") { "b" } }
  show { s.scrub(1) { "b" } }
  show { s.scrub(nil) { "b" } }
  show { s.scrub("a", "b") { "c" } }
  show { s.scrub { |b| "<#{b.bytes.join(" ")} #{b.encoding}>" } }
  show { s.scrub { "é" } }
  show { s.scrub { "\xfe".b } } unless s.encoding == Encoding::UTF_8
  show { s.scrub { "" } }
  show { s.scrub { 1 } }
  show { t = s.dup; [t.scrub!(nil).equal?(t), t, t.encoding] }
  show { t = s.dup; [t.scrub! { "-" }.equal?(t), t, t.encoding] }
  show { t = s.dup; t.scrub!("r") { "b" } }
  show { s.dup.freeze.scrub! }
  show { s.dup.freeze.scrub!("-") }
  show { s.dup.freeze.scrub!("\xfe") }
  show { s.dup.freeze.scrub!(1) }
  show { s.dup.freeze.scrub! { "-" } }
  show { s.dup.freeze.scrub! { 1 } }
  show { s.scrub.equal?(s) }
end
t = ascii("a\xffb")
show { t.scrub! { raise "stop" } }
show { t }
show { t.scrub { break "out" } }
show { t.scrub { next "n" } << "é" }
show { ascii("ab\xff" * 300).scrub { "xyz" }.sum }
