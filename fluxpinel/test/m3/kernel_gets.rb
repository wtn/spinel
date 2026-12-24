# Kernel#gets, #readline and #readlines read ARGF's lines, and $< is ARGF
require "tmpdir"
path = File.join(Dir.tmpdir, "fx_gets_#{Process.pid}")
File.write(path, "1\n2\n3\n4\n5\n6\n7\na|b\n8\n9\n")
ARGV.replace([path])

p gets
p gets()
p self.send(:gets), Kernel.gets
p readline, $_
p $<.class == ARGF.class, $<.gets
p readline(chomp: true)
p gets("|")
p readlines.size
p gets, $_
begin
  readline
rescue EOFError => e
  p e.message
end

ARGV.replace([path])
while line = gets
  print line
end
p line

p $>
$> << "to $>\n"
File.delete(path)
