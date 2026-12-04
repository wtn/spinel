# Zlib::Deflate's block form hands output on as CRuby's output buffer does:
# in 16384-byte pieces as they fill, the rest held for the next call (one
# without a block answers it ahead of its own), and what is left at the end
# of the stream; each call with a block answers nil
require "zlib"

d = Zlib::Deflate.new(6, -15)
got = []
p d.deflate("abc" * 3, Zlib::SYNC_FLUSH) { |x| got << x }
p got.size
held = d.deflate("def", Zlib::SYNC_FLUSH)
p d.deflate("ghi", Zlib::SYNC_FLUSH) { |x| got << x }
p got.size
p d.finish { |x| got << x }
p got.size, d.finish.bytesize
p Zlib::Inflate.new(-15).inflate(held + got.join) == "abc" * 3 + "def" + "ghi"

e = Zlib::Deflate.new(6, -15)
x = 7
big = String.new
100_000.times { x = (x * 1103515245 + 12345) & 0x7fffffff; big << ((x >> 16) & 0xff).chr }
big = big.b
pieces = []
p e.deflate(big, Zlib::SYNC_FLUSH) { |y| pieces << y }
p pieces.map(&:bytesize).uniq
p e.finish { |y| pieces << y }
p pieces.size, pieces.last.bytesize < 16384
p Zlib::Inflate.new(-15).inflate(pieces.join) == big
p e.total_out == pieces.sum(&:bytesize)

f = Zlib::Deflate.new
out = []
p f.deflate("abc", Zlib::FINISH) { |y| out << y }
p out.size, Zlib::Inflate.inflate(out.join), f.finish.bytesize
