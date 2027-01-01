# IO.new and IO.for_fd of a descriptor read mode: and the encodings, and a
# mode that the descriptor does not allow raises Errno::EINVAL.
def try
  p yield
rescue SystemCallError, ArgumentError => e
  puts "#{e.class}: #{e.message}"
end

r, w = IO.pipe
rd = r.fileno
wr = w.fileno
try { IO.new(wr, mode: "r", autoclose: false).class }
try { IO.new(wr, "r", autoclose: false).class }
try { IO.new(rd, mode: "w", autoclose: false).class }
try { IO.for_fd(rd, mode: "a", autoclose: false).class }
try { IO.for_fd(rd, mode: "r+", autoclose: false).class }
try { IO.new(rd, mode: "z", autoclose: false).class }
try { IO.new(rd, mode: IO::WRONLY, autoclose: false).class }
try { IO.new(rd, IO::WRONLY, autoclose: false).class }
try { File.new(rd, mode: "w", autoclose: false).class }

try { IO.new(rd, mode: "r", autoclose: false).fileno == rd }
try { IO.new(rd, mode: IO::RDONLY, autoclose: false).fileno == rd }
try { IO.new(wr, mode: nil, autoclose: false).fileno == wr }
mode = [+"rb", 1][0]
try { IO.new(rd, mode: mode, autoclose: false).binmode? }

try { IO.for_fd(rd, external_encoding: "BINARY", autoclose: false).external_encoding }
name = ["BINARY", "UTF-8"][0]
try { IO.for_fd(rd, external_encoding: name, autoclose: false).external_encoding }
try { IO.new(rd, mode: "r:binary", autoclose: false).external_encoding }
try { IO.new(rd, "r", encoding: "UTF-8", autoclose: false).external_encoding }

out = IO.new(wr, mode: "w", autoclose: false)
out.puts "text"
out.flush
try { IO.new(rd, mode: "r", autoclose: false).gets }
