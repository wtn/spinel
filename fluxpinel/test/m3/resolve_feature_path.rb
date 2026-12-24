# $LOAD_PATH.resolve_feature_path answers the file that a require of the name reads, and does not read it
require "tmpdir"
class Pth; def initialize(v) = @v = v; def to_path = @v; end
def try
  yield
rescue StandardError => e
  "#{e.class}: #{e.message}"
end
Dir.mktmpdir do |dir|
  dir = File.realpath(dir)
  Dir.mkdir("#{dir}/lib")
  Dir.mkdir("#{dir}/lib/deep")
  Dir.mkdir("#{dir}/lib/adir.rb")
  %w[lib/one.rb lib/deep/two.rb lib/noext here.rb].each { |f| File.write("#{dir}/#{f}", "$ran = __FILE__\n") }
  Dir.chdir(dir) do
    p $:.resolve_feature_path("one")
    $:.unshift("#{dir}/lib")
    ["one", "one.rb", "deep/two", "deep/../one", "noext", "here", "./here", "./here.rb", "../nope", "#{dir}/here", "#{dir}/lib", "adir", "deep", "", "set", "thread", "none", Pth.new("one")].each do |n|
      r = $LOAD_PATH.resolve_feature_path(n)
      p r && [r[0], r[1].delete_prefix(dir)]
    end
    p $ran, require("one"), $ran.delete_prefix(dir), $:.resolve_feature_path("one")[1] == $ran
    $:.shift
    $:.push(Pth.new("#{dir}/lib"))
    p $:.resolve_feature_path("deep/two")[1].delete_prefix(dir)
    p $:.resolve_feature_path("json").then { |t, f| [t, File.basename(f)] }, $:.resolve_feature_path("json/add/core")&.first, $:.resolve_feature_path("date")&.first
  end
end
[[1], [nil], [], ["a", "b"], ["a\0"]].each { |a| p try { $:.resolve_feature_path(*a) } }
p $:.respond_to?(:resolve_feature_path), [].respond_to?(:resolve_feature_path), $:.dup.respond_to?(:resolve_feature_path)
p try { [].resolve_feature_path("json") }, $:.send(:resolve_feature_path, "none")
