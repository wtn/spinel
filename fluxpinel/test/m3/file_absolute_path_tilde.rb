# File.absolute_path keeps a leading "~", which File.expand_path reads as
# the home directory.
require "tmpdir"
ENV["HOME"] = "/home/me"
Dir.chdir(Dir.tmpdir) do
  d = Dir.pwd
  p File.absolute_path("~") == File.join(d, "~"), File.absolute_path("~", nil) == File.join(d, "~")
  p File.absolute_path("~nosuchuser/x") == File.join(d, "~nosuchuser/x")
  p File.absolute_path("x", "~") == File.join(d, "~/x")
  p %w[~ ~/a].map(&File.method(:absolute_path)) == [File.join(d, "~"), File.join(d, "~/a")]
end
p File.absolute_path("~/x", "/b"), File.absolute_path("../x", "/a/b"), File.absolute_path("/~/x")
p File.expand_path("~"), File.expand_path("~/x", "/b"), File.expand_path("x", "~"), File.expand_path("~", nil)
