require "tmpdir"

# A file that runs under a link path, and reopens the constant that an autoload names by the real directory
# through $LOAD_PATH: the autoload loads the file again, as CRuby does, and both paths are listed
Dir.mktmpdir do |dir|
  t = File.realpath(dir)
  Dir.mkdir(File.join(t, "real"))
  File.symlink(File.join(t, "real"), File.join(t, "link"))
  File.write(File.join(t, "real", "qux.rb"), "module Qux\n  V = 1 unless const_defined?(:V)\n  (@runs ||= []) << __FILE__.sub(\"#{t}\", \"T\")\n  def self.runs = @runs\nend\n")
  $LOAD_PATH.unshift(File.join(t, "link"))
  show = -> { $LOADED_FEATURES.grep(/qux/).map { _1.sub(t, "T") } }
  autoload :Qux, "qux"
  p autoload?(:Qux)
  p require(File.join(t, "link", "qux"))
  p Qux::V, Qux.runs
  p show.call, autoload?(:Qux)
  p require("qux"), require(File.join(t, "link", "qux"))
  p show.call
end
