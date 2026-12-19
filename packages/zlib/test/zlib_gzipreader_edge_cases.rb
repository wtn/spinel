# GzipReader: a stream cut after a header that promises a field, ungetc of a UTF-8 character, one-byte
# characters in a binary reader, and a file closed when the reader cannot be made.
require "zlib"
require "stringio"
def t(l); v = yield; puts "#{l}: #{v.inspect}"; rescue Exception => e; puts "#{l}: #{e.class}: #{e.message}"; end
# 1 header-only streams with optional fields
{ fextra: 4, fname: 8, fcomment: 16 }.each do |n, f|
  hdr = [0x1f, 0x8b, 8, f, 0, 0, 0, 0, 0, 3].pack("C*")
  t("hdr_#{n}") { Zlib::GzipReader.new(StringIO.new(hdr)).read }
  t("gunzip_#{n}") { Zlib.gunzip(hdr) }
end
# 2 ungetc after getc over multibyte
z = Zlib.gzip("éx")
t("ungetc") { g = Zlib::GzipReader.new(StringIO.new(z)); c = g.getc; g.ungetc(c); g.read }
# 3 binary getc
t("bin_getc") { g = Zlib::GzipReader.new(StringIO.new(Zlib.gzip("éX")), external_encoding: Encoding::BINARY); [g.getc, g.getc, g.getc, g.pos] }
t("bin_each_char") { g = Zlib::GzipReader.new(StringIO.new(Zlib.gzip("éX")), external_encoding: Encoding::BINARY); g.each_char.to_a }
# 5 file leak on non-gzip
File.write("/tmp/spinel_gzreader_notgz.bin", "plain text")
t("open_notgz") { Zlib::GzipReader.open("/tmp/spinel_gzreader_notgz.bin") { |g| g.read } }
