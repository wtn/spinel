# A gzip header's XFL and OS bytes as CRuby writes them: Zlib::Deflate with a
# gzip window_bits takes zlib's (XFL 2 for level 9, 4 under level 2 or for a
# Huffman-only strategy, 0 otherwise; the OS byte zlib's system names), and
# Zlib.gzip takes GzipWriter's (XFL 4 for level 1, 2 for level 9; OS_CODE)
require "zlib"

zos = RUBY_PLATFORM.include?("darwin") ? 19 : 3
[0, 1, 2, 6, 9, -1].each do |lv|
  whole = Zlib::Deflate.new(lv, 31).deflate("abc", Zlib::FINISH)
  piece = Zlib::Deflate.new(lv, 31).deflate("abc", Zlib::SYNC_FLUSH)
  gz = Zlib.gzip("abc", level: lv)
  p [lv, whole.getbyte(8), whole.getbyte(9) == zos, piece.getbyte(8), piece.getbyte(9) == zos,
     gz.getbyte(8), gz.getbyte(9), Zlib.gunzip(gz)]
end
[6, 9].each do |lv|
  d = Zlib::Deflate.new(lv, 31, Zlib::DEF_MEM_LEVEL, Zlib::HUFFMAN_ONLY)
  out = d.deflate("abc", Zlib::FINISH)
  p [lv, out.getbyte(8), Zlib::Inflate.new(31).inflate(out)]
end
p Zlib::OS_CODE
