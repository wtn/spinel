# File.chmod raises TypeError for a nil mode, and the file keeps its mode. File.chown takes nil for an owner or a group.
require "tmpdir"

def t
  yield
rescue TypeError => e
  e.class
end

Dir.mktmpdir do |dir|
  f = File.join(dir, "f")
  File.write(f, "")
  File.chmod(0600, f)
  mode = -> { format("%o", File.stat(f).mode & 07777) }
  p t { File.chmod(nil, f) }, mode[]
  p t { File.chmod(nil) }
  p t { File.chmod(nil, f, f) }, mode[]
  p t { File.open(f) { |io| io.chmod(nil) } }, mode[]
  p t { File.chmod("0644", f) }, mode[]
  p t { File.chown(nil, nil, f) }, t { File.chown(nil, File.stat(f).gid, f) }, mode[]
  p t { File.chmod(0644, f) }, mode[]
end
