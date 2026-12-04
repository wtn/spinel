# Zlib::Deflate#total_out: the bytes the stream has written, header and
# checksum included, whether by #deflate, #flush or #finish; Zlib::Error
# once the stream is closed
require "zlib"

d = Zlib::Deflate.new
p d.total_out
outs = []
outs << d.deflate("hello " * 10)
p d.total_out == outs.sum(&:bytesize)
outs << d.flush
p d.total_out == outs.sum(&:bytesize)
d << "xyz"
p d.total_out == outs.sum(&:bytesize)
outs << d.finish
p d.total_out == outs.sum(&:bytesize)
p Zlib::Inflate.inflate(outs.join) == "hello " * 10 + "xyz"
d.close
p((d.total_out rescue $!.class))

e = Zlib::Deflate.new(6, -15)
a = e.deflate("abc", Zlib::FULL_FLUSH)
p e.total_out == a.bytesize, a.bytesize > 0
b = e.finish
p e.total_out == a.bytesize + b.bytesize

f = Zlib::Deflate.new(9, 31)
s = f.deflate("q" * 100, Zlib::FINISH)
p f.total_out == s.bytesize
p((f.flush rescue $!.class), f.total_out == s.bytesize)
