# A Deflate's flushes as zlib writes them: level 0 stores the input, the
# zlib header names the level, each SYNC_FLUSH and FULL_FLUSH ends in the
# empty stored block 00 00 ff ff, and a flush with nothing new is a BufError
# unless it ranks above the last one
require "zlib"

[Zlib::SYNC_FLUSH, Zlib::FULL_FLUSH].each do |mode|
  d = Zlib::Deflate.new(0, -15)
  p d.deflate("hello hello hello", mode).unpack1("H*")
  p d.deflate("world", mode).unpack1("H*")
  p d.finish.unpack1("H*")
end
p Zlib::Deflate.deflate("abc", 0).unpack1("H*")
p Zlib::Deflate.deflate("", 0).unpack1("H*")
d = Zlib::Deflate.new(0, -15)
d << "ab"
p d.finish.unpack1("H*")
big = (0...3000).map { |i| (i * 7919 % 251).chr }.join
p Zlib::Deflate.new(0, -15).deflate(big, Zlib::FULL_FLUSH).bytesize

# the header's FLG byte for each level
[-1, 0, 1, 2, 5, 6, 7, 9].each do |lv|
  p [lv, Zlib::Deflate.deflate("abc", lv).byteslice(0, 2).unpack1("H*")]
  p [lv, Zlib::Deflate.new(lv).deflate("abc", Zlib::SYNC_FLUSH).byteslice(0, 2).unpack1("H*")]
end

# RFC 7692: each FULL_FLUSH message, its 00 00 ff ff taken off, inflates on
# its own in a fresh raw inflater once the four bytes are put back
msgs = ["hello hello hello", "world world", "x" * 70000, big, "hello world"]
[0, 1, 6, 9].each do |lv|
  d = Zlib::Deflate.new(lv, -15)
  r = msgs.map do |m|
    out = d.deflate(m, Zlib::FULL_FLUSH)
    tail = out.byteslice(-4, 4) == "\x00\x00\xff\xff".b
    body = out.byteslice(0, out.bytesize - 4)
    tail && Zlib::Inflate.new(-15).inflate(body + "\x00\x00\xff\xff".b) == m
  end
  p [lv, r]
end

# an empty flush
n, s, f = Zlib::NO_FLUSH, Zlib::SYNC_FLUSH, Zlib::FULL_FLUSH
[
  [["", s], ["", s]], [["", f], ["", f]], [["", s], ["", f]], [["", f], ["", s]],
  [["ab", s], ["", f]], [["ab", f], ["", s]], [["ab", f], ["", f]],
  [["ab", n], ["", f]], [["ab", f], ["", n], ["", f]], [["ab", s], ["", f], ["", f]],
  [["ab", f], ["cd", n], ["", f]], [["ab", s], [:flush, f]], [["ab", f], [:flush, f]],
].each do |seq|
  d = Zlib::Deflate.new(6, -15)
  r = seq.map do |inp, mode|
    out = inp == :flush ? d.flush(mode) : d.deflate(inp, mode)
    out.empty? ? "" : out.byteslice(-5, 5).unpack1("H*")
  rescue Zlib::Error => e
    e.class
  end
  p r
end
