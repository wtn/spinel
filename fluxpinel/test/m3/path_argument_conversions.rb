# What a path argument takes: to_path before to_str, and the to_str of what to_path answers
require "tmpdir"
class Pth; def initialize(v) = @v = v; def to_path = @v; end
class Str; def initialize(v) = @v = v; def to_str = @v; end
class Both < Str; def to_path = "f.rb"; end
def try
  yield
rescue StandardError, LoadError => e
  "#{e.class}: #{e.message}"
end
own = Object.new
def own.to_path = "f.rb"
str = Object.new
def str.to_str = "f.rb"
nst = Pth.new(str)
Dir.mktmpdir do |dir|
  Dir.chdir(dir) do
    File.write("f.rb", "$ran = :f\n")
    Dir.mkdir("d")
    objs = { "file" => File.open("f.rb"), "dir" => Dir.new("d"), "own" => own, "str" => str, "nst" => nst, "two" => Pth.new(Str.new("f.rb")),
             "both" => Both.new("x"), "nil" => Pth.new(nil), "int" => Pth.new(1), "sym" => Str.new(:a), "obj" => Object.new, "n" => nil, "s" => :f }
    objs.each do |n, o|
      puts "== #{n}"
      p try { File.exist?(o) }, try { File.join("a", o) }, try { File.join([o, ["b"]]) }, try { File.basename(o) }, try { File.expand_path(o) == File.expand_path(File.path(o)) }
      p try { File.size(o).class }, try { File.fnmatch("*.rb", o) }, try { Dir.glob(o) }, try { File.stat(o).directory? }
      $ran = nil
      p try { load(o); $ran }, try { require(o) }, try { autoload(:"C#{n}", o); autoload?(:"C#{n}") }
    end
    p File.expand_path("x", nil) == File.expand_path("x"), File.expand_path("x", objs["dir"]) == File.expand_path("d/x")
    $ran = nil
    abs = Pth.new(Str.new(File.expand_path("f.rb")))
    p require(abs), $ran, require(abs)
    p try { require("f\0") }
    p try { File.exist?(File.stat("f.rb")) }, try { File.join(File.stat("d"), "a") }, try { File.basename($stdin) }
  end
end
i = Object.new
def i.to_int = 1
p [5, 6].at(i), [5, 6].first(i), "ab"[i], "x" * i, "a" + str, [1, 2, 3].rotate(i)
class Symbol; def to_str = to_s; end
p ["a", :b].join, "ab".index(:b), File.join("a", :b), File.exist?(:nope)
class Object; def to_path = "all"; end
p File.basename(1), File.basename(nil), File.basename(Object.new), File.basename("s")
