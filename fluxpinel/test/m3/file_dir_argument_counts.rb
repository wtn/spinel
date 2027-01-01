# A class method of File or Dir with a wrong count of arguments raises ArgumentError, and a path with a NUL does.
def t
  p yield
rescue ArgumentError, SystemCallError, TypeError => e
  puts "#{e.class}: #{e.message}"
end

%i[exist? file? size size? zero? mtime birthtime stat ftype readlink extname absolute_path? basename
   expand_path realpath identical? link rename truncate fnmatch?].each do |m|
  print m, " "
  t { File.send(m) }
  print m, " "
  t { File.send(m, "/", "/", "/", "/") }
end
%i[exist? empty? children entries rmdir mkdir glob open].each do |m|
  print m, " "
  t { Dir.send(m) }
  print m, " "
  t { Dir.send(m, "/", "/", "/", "/") }
end
t { File.chmod }
t { File.utime(1) }
t { FileTest.file? }
t { FileTest.identical?("/") }
t { Dir.pwd(1) }
t { File.exist?("/", x: 1) }
t { Dir.children(encoding: "utf-8") }

class Nul
  def to_path = "a\0b"
end
t { Dir.glob(Nul.new) }
t { Dir[Nul.new] }
t { Dir.glob(["*", Nul.new]) }
t { File.birthtime("a\0b") }

t { File::Stat.new("/nope") }
t { File.birthtime("/nope") }
t { [File.birthtime("/").class, File.respond_to?(:birthtime)] }
t { File.open("/") { |f| File.birthtime(f) == File.birthtime("/") } }
