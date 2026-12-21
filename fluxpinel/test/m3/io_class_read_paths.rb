def t(label)
  p [label, yield]
rescue => e
  p [label, e.class, e.message]
end
P = "/tmp/fx_io_read_#{$$}.txt"
W = "/tmp/fx_io_write_#{$$}.txt"
File.write(P, "one\ntwo\nthree\n")
t(:fe_enum) { File.foreach(P).to_a }
t(:fe_enum_class) { File.foreach(P).class }
t(:fe_enum_chomp) { File.foreach(P, chomp: true).to_a }
t(:fe_enum_sep) { File.foreach(P, "t").to_a }
t(:fe_enum_next) { e = File.foreach(P); [e.next, e.next] }
t(:fe_enum_size) { File.foreach(P).size }
t(:fe_enum_map) { File.foreach(P).map(&:size) }
t(:fe_enum_wi) { File.foreach(P).with_index.to_a }
t(:fe_miss) { File.foreach("/nonexist").to_a }
t(:fe_blk) { a = []; File.foreach(P) { |l| a << l }; a }
t(:io_read) { IO.read(P) }
t(:io_read_n) { IO.read(P, 5) }
t(:io_read_off) { IO.read(P, 5, 2) }
t(:io_readlines) { IO.readlines(P) }
t(:io_readlines_chomp) { IO.readlines(P, chomp: true) }
t(:io_readlines_sep) { IO.readlines(P, "t") }
t(:io_readlines_lim) { IO.readlines(P, 2) }
t(:io_foreach) { a = []; IO.foreach(P) { |l| a << l }; a }
t(:io_foreach_enum) { IO.foreach(P).to_a }
t(:io_foreach_chomp) { IO.foreach(P, chomp: true).to_a }
t(:io_binread) { IO.binread(P) }
t(:io_binread_n) { IO.binread(P, 3, 1) }
t(:io_read_miss) { IO.read("/nonexist") }
t(:io_readlines_miss) { IO.readlines("/nonexist") }
t(:io_write) { IO.write(W, "abc") }
t(:io_write_back) { File.read(W) }
t(:io_binwrite) { IO.binwrite(W, "xyz") }
t(:fe_lazy) { File.foreach("/nonexist").class }
t(:io_lazy) { IO.foreach("/nonexist").class }
File.delete(P)
File.delete(W) if File.exist?(W)
