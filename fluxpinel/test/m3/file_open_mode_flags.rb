# File.open with a path: the mode, perm: and flags: as CRuby reads them.
PATH = "/tmp/fx_open_flags_#{$$}"
File.write(PATH, "abc")

def t
  p yield
rescue => e
  puts "#{e.class}: #{e.message.sub(PATH, "PATH")}"
end

t { File.open(PATH, "r", mode: "w") { 1 } }
t { File.open(PATH, "r", 0600, perm: 0600) { 1 } }
t { File.open(PATH, "rb", binmode: true) { 1 } }
t { File.open(PATH, "rt", textmode: true) { 1 } }
t { File.open(PATH, "rb", textmode: true) { 1 } }
t { File.open(PATH, File::RDONLY, binmode: true, textmode: true) { 1 } }
t { File.open(PATH, "r:utf-8", encoding: "us-ascii") { 1 } }
t { File.open(PATH, "rbt") { 1 } }
t { File.open(PATH, "r\0b") { 1 } }
t { File.open(PATH, "r", 1, 2, 3) }
t { File.read(PATH) }

t { File.open(PATH, flags: File::RDONLY) { |f| f.read } }
t { File.open(PATH, "w", flags: File::EXCL) { 1 } }
t { File.open(PATH, "r+", flags: File::TRUNC) { |f| f.write("new"); f.rewind; f.read } }
t { File.open(PATH, File::WRONLY, flags: File::APPEND) { |f| f.write("er") } }
t { File.read(PATH) }
t { File.open(PATH, flags: "r") { 1 } }
t { File.open(PATH, mode: nil, perm: nil, flags: nil) { |f| f.read } }
t { open(PATH, flags: File::RDONLY) { |f| f.read(1) } }

t { File.open(PATH, binmode: true) { |f| [f.binmode?, f.external_encoding] } }
t { File.open(PATH, binmode: true, encoding: "utf-8") { |f| [f.binmode?, f.external_encoding] } }
t { File.open(PATH, "r:utf-8", binmode: true) { |f| [f.binmode?, f.external_encoding] } }
t { File.open(PATH, binmode: false) { |f| [f.binmode?, f.external_encoding] } }

flags = Object.new
def flags.to_int = File::RDONLY
t { File.open(PATH, flags) { |f| f.read(1) } }
t { File.open(PATH, flags: flags) { |f| f.read(1) } }
t { File.open(PATH, flags: 2**40) { |f| f.read(1) } }
t { File.open(PATH, "w", flags: -2**40) { |f| f.read(1) } }
t { File.size(PATH) }
File.delete(PATH)
