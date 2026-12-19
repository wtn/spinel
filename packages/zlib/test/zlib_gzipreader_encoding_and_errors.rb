# GzipReader text readers answer the external encoding; a stream that is not gzip, or whose
# checksum, length or footer is wrong, raises the GzipFile error CRuby raises.
require "zlib"
require "stringio"

s = "héllo ☃\nsecond line\n"
z = Zlib.gzip(s)

r = Zlib::GzipReader.wrap(StringIO.new(z)) { |g| g.read }
p r == s, r.encoding
p Zlib.gunzip(z) == s, Zlib.gunzip(z).encoding
g = Zlib::GzipReader.new(StringIO.new(z))
p g.external_encoding
l = g.gets
p l, l.encoding
p g.getc, g.getc.encoding
rest = g.read(4)
p rest, rest.encoding
g.close

b = Zlib::GzipReader.wrap(StringIO.new(z), external_encoding: Encoding::BINARY) { |x| x.read }
p b == s, b.encoding
e = Zlib::GzipReader.wrap(StringIO.new(z), external_encoding: "UTF-8") { |x| x.read }
p e.encoding, e.bytesize
Zlib::GzipReader.wrap(StringIO.new(z)) { |x| p x.each_line.map(&:encoding).uniq, x.eof? }
Zlib::GzipReader.wrap(StringIO.new(z)) { |x| p x.readlines.map(&:encoding).uniq }

def attempt(label)
  v = yield
  puts "#{label}: ok"
rescue Zlib::Error => e
  puts "#{label}: #{e.class} #{e.message}"
end

good = Zlib.gzip("hello world, hello world")
bad_crc = good.dup.b
bad_crc.setbyte(bad_crc.bytesize - 6, bad_crc.getbyte(bad_crc.bytesize - 6) ^ 0xff)
bad_len = good.dup.b
bad_len.setbyte(bad_len.bytesize - 1, bad_len.getbyte(bad_len.bytesize - 1) ^ 1)
nofoot = good.byteslice(0, good.bytesize - 8)
{ "empty" => "", "text" => "not gzip at all", "one byte" => "\x1f".b, "crc" => bad_crc,
  "length" => bad_len, "no footer" => nofoot, "header only" => good.byteslice(0, 10) }.each do |k, v|
  attempt("gunzip #{k}") { Zlib.gunzip(v) }
  attempt("new #{k}") { Zlib::GzipReader.new(StringIO.new(v)) }
  attempt("wrap #{k}") { Zlib::GzipReader.wrap(StringIO.new(v)) { |x| x.read } }
end

# an empty member reads as binary text, as CRuby leaves it
p Zlib::GzipReader.wrap(StringIO.new(Zlib.gzip(""))) { |g| g.read }.encoding
p Zlib::GzipReader.wrap(StringIO.new(Zlib.gzip(""))) { |g| g.gets }

# the header-CRC flag is refused
h = Zlib.gzip("hello").b
h.setbyte(3, h.getbyte(3) | 2)
begin
  Zlib::GzipReader.new(StringIO.new(h))
rescue => e
  p e.class, e.message
end
