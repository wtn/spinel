require "zlib"
require "stringio"

# a gzip member with the header-CRC flag (FHCRC) and its two CRC bytes
g = Zlib.gzip("hello").b
head = g.byteslice(0, 10)
head.setbyte(3, head.getbyte(3) | 2)
crc16 = Zlib.crc32(head) & 0xffff
member = head + [crc16].pack("v") + g.byteslice(10, g.bytesize - 10)

begin
  p Zlib.gunzip(member)
rescue Zlib::GzipFile::Error => e
  p e.class, e.message
end

# a plain member still decodes
p Zlib.gunzip(g)
p Zlib.gunzip(Zlib.gzip("héllo ☃")).bytesize

# without the gzip magic the stream is not gzip, whatever its flags byte holds
begin
  Zlib.gunzip("x" * 12)
rescue Zlib::GzipFile::Error => e
  p e.class, e.message
end

# the encryption flag and the reserved bits are refused too, with a message each
g.freeze
[0x20, 0x40, 0x80, 0xc0, 0xe0, 0x22, 0x41].each do |f|
  h = g.dup
  h.setbyte(3, f)
  begin
    Zlib.gunzip(h)
  rescue Zlib::GzipFile::Error => e
    p [f, e.message]
  end
  begin
    Zlib::GzipReader.new(StringIO.new(h))
  rescue Zlib::GzipFile::Error => e
    p [f, e.message]
  end
end
