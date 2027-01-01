# A "BOM|utf-8" encoding skips a byte order mark where a file is opened
require "tmpdir"
path = File.join(Dir.tmpdir, "spinel_open_bom_#{$$}")
begin
  ["\xef\xbb\xbfh\u00e9,1\nb,2\n", "h\u00e9\n", "\xef\xbb\xbf", "\xef\xbbx\n", "\xef\xbb\xbf\xef\xbb\xbfz\n", ""].each do |text|
    File.binwrite(path, text)
    File.open(path, "r:bom|utf-8") do |f|
      p f.external_encoding, f.binmode?, f.pos, f.eof?, f.gets, f.lineno
      f.rewind
      p f.read.bytesize
    end
    File.open(path, "rb", encoding: "BOM|UTF-8") { |f| s = f.read; p s, s.encoding, f.binmode? }
    mode, enc = "r+:BOM|utf-8 bom|utf-8:utf-8".split
    File.open(path, mode) { |f| p f.read(2), f.pos }
    f = File.new(path, "r", encoding: enc)
    p f.each_line.to_a
    f.close
    p File.read(path, encoding: "bom|utf-8"), File.read(path, mode: "rb:BOM|UTF-8").encoding
    p File.read(path, 2, encoding: "bom|utf-8"), File.read(path, nil, 1, encoding: "bom|utf-8"), File.read(path, 3, 1, encoding: "bom|utf-8")
    p File.readlines(path, mode: "r:bom|utf-8"), IO.readlines(path, ",", chomp: true, encoding: "bom|utf-8"), File.readlines(path, 2, encoding: "bom|utf-8")
    File.foreach(path, encoding: "bom|utf-8") { |l| p l }
    p File.foreach(path, chomp: true, mode: "r:bom|utf-8").to_a
  end

  File.binwrite(path, "\xef\xbb\xbfabc\n")
  File.open(path, "r+:bom|utf-8") { |f| f.write("X"); p f.pos }
  File.open(path, "r+:bom|utf-8") { |f| p f.getc, f.pos; f.write("Y") }
  p File.binread(path)
  File.open(path, "a+:bom|utf-8") { |f| f.write("end"); f.rewind; p f.read }
  File.open(path, File::RDONLY, encoding: "bom|utf-8") { |f| p f.readchar }
  # set_encoding and reopen keep the mark
  File.open(path) { |f| f.set_encoding("bom|utf-8"); p f.external_encoding, f.getc }
  f = File.open(path)
  f.reopen(path, "r:bom|utf-8")
  p f.external_encoding, f.getc
  f.close
  File.open(path, "w:bom|utf-8") { |f| f.write("new") }
  p File.binread(path)
ensure
  File.delete(path)
end

["\xef\xbb\xbfpipe", "\xef\xbb!", "\xff!", ""].each do |bytes|
  reader, writer = IO.pipe
  writer.write(bytes)
  writer.close
  io = IO.for_fd(reader.fileno, "r:bom|utf-8", autoclose: false)
  p io.external_encoding, io.read
  io.close
  reader.close
end
