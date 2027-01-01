# IO#getc and #each_char on bytes that are no whole UTF-8 character, and
# IO#ungetc of "\0"
require "tmpdir"
path = File.join(Dir.tmpdir, "spinel_getc_partial_#{$$}")
begin
  ["\xef\xbbx\n", "\xefx", "\xf0\x9fab", "\xf0\x9f\x98\xe2\x82\xac", "\xe2\x82\xac\xe2\x82", "\xf0\x9f\x98",
   "\xc3\xc3\xa9", "\xed\xa0\x80z", "\xc0\xafq", "\xe0\x80", "\xf4\x90\x80", "\xf5a", "\x80b", "h\u00e9\u{1f600}", ""].each do |text|
    File.binwrite(path, text)
    File.open(path, "r:utf-8") do |f|
      p f.each_char.to_a
      f.rewind
      while (c = f.getc)
        p [c, f.pos]
      end
      f.rewind
      p f.getc, f.read
    end
    File.open(path, "rb") { |f| p f.each_char.to_a }
    reader, writer = IO.pipe
    writer.write(text)
    writer.close
    p reader.each_char.to_a
    reader.close
  end

  ["\0\0x", "a\0b", "\0z"].each do |text|
    File.binwrite(path, text)
    ["r", "rb"].each do |mode|
      File.open(path, mode) do |f|
        c = f.getc
        f.ungetc(c)
        p f.pos, f.read
      end
      File.open(path, mode) { |f| f.read(2); f.ungetc("\0z"); p f.getc, f.read }
      File.open(path, mode) { |f| f.ungetc(""); p f.read }
    end
  end

  # a broken character that lies over the end of a stream's buffer
  [511, 1023, 4094, 4095, 65535].each do |at|
    File.binwrite(path, "a" * at + "\xF0\x9F\x98x\xE2\x82yz")
    File.open(path) do |f|
      f.read(at)
      p Array.new(8) { f.getc&.bytes }, f.pos - at
    end
  end
ensure
  File.delete(path)
end
