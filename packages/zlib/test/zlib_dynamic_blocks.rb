# Deflate writes each block in the form that takes the fewest bits: codes
# built for the block's own symbols (BTYPE 2) for text, a stored block
# (BTYPE 0) for bytes that do not compress, as zlib does. Each output reads
# back through Inflate at each level, whole, in pieces, and in each wrapper
require "zlib"

words = %w[the quick brown fox jumps over lazy dog spinel ruby compiler deflate block huffman]
x = 7
text = String.new
while text.bytesize < 120_000
  x = (x * 1103515245 + 12345) & 0x7fffffff
  text << words[(x >> 8) % words.size] << ((x >> 4) % 9 == 0 ? ".\n" : " ")
end
noise = String.new
3000.times { x = (x * 1103515245 + 12345) & 0x7fffffff; noise << ((x >> 16) & 0xff).chr }
noise = noise.b
json = (1..800).map { |i| %({"id":#{i},"name":"item#{i % 37}","tags":["a","b#{i % 5}"],"ok":#{i.even?}}) }.join(",")
inputs = { "text" => text, "noise" => noise, "json" => "[#{json}]", "x" => "x" * 70_000, "empty" => "" }

# the first block's type, from the low bits of a raw stream's first byte
inputs.each do |name, s|
  next if s.empty?
  raw = Zlib::Deflate.new(6, -15).deflate(s, Zlib::FINISH)
  p [name, (raw.getbyte(0) >> 1) & 3]
end

# much smaller than the fixed code made them
p Zlib::Deflate.new(6, -15).deflate("x" * 70_000, Zlib::FULL_FLUSH).bytesize < 100
p Zlib::Deflate.deflate(text).bytesize < text.bytesize / 3

[-1, 0, 1, 4, 6, 9].each do |lv|
  r = inputs.map do |name, s|
    whole = Zlib::Inflate.inflate(Zlib::Deflate.deflate(s, lv)) == s
    pieces = [-15, 15, 31].all? do |wb|
      [Zlib::NO_FLUSH, Zlib::SYNC_FLUSH, Zlib::FULL_FLUSH].all? do |mode|
        d = Zlib::Deflate.new(lv, wb)
        out = String.new.b
        step = s.bytesize / 4 + 1
        i = 0
        while i < s.bytesize
          out << d.deflate(s.byteslice(i, step), mode)
          i += step
        end
        out << d.finish
        Zlib::Inflate.new(wb).inflate(out) == s
      end
    end
    whole && pieces
  end
  p [lv, r]
end
