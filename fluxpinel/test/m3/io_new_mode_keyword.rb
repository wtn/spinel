# IO.new on a descriptor reads mode: and the encoding in a mode.
def t
  p yield
rescue ArgumentError, IOError, SystemCallError => e
  puts "#{e.class}: #{e.message}"
end

r, w = IO.pipe
w << "x\xff"
w.close
io = IO.new(r.fileno, mode: "rb", autoclose: false)
p io.external_encoding, io.read.encoding
t { IO.new(r.fileno, "rb:utf-8", autoclose: false).external_encoding }
t { IO.new(r.fileno, "r:ascii-8bit", autoclose: false).external_encoding }
t { IO.for_fd(r.fileno, mode: "rb", autoclose: false).external_encoding }
t { IO.new(r.fileno, mode: nil, autoclose: false).external_encoding }
t { IO.new(r.fileno, mode: "zz", autoclose: false) }
t { IO.new(r.fileno, "", autoclose: false) }
t { IO.new(r.fileno, mode: "w", autoclose: false) }
t { IO.new(r.fileno, "r", mode: "r", autoclose: false) }
t { IO.new(r.fileno, "r:utf-8", encoding: "ascii", autoclose: false) }
t { IO.new(r.fileno, "rb", binmode: true, autoclose: false) }
t { IO.new(r.fileno, "rt", binmode: true, autoclose: false) }

r, w = IO.pipe
io = IO.new(w.fileno, mode: File::WRONLY, autoclose: false)
io << "q"
io.flush
p r.readpartial(1)
t { io.read }
