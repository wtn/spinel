# $; is the default separator of split, $/ of the line readers and chomp, and $, and $\ are those of print and join.
require "stringio"
$VERBOSE = nil

def t
  p yield
rescue TypeError, FrozenError => e
  puts "#{e.class}: #{e.message}"
end

def io(text)
  r, w = IO.pipe
  w.write(text)
  w.close
  r
end

t { $; = 5 }
t { $-F = :a }
t { $/ = 5 }
t { $-0 = [] }
t { $, = 5 }
t { $\ = 5 }
alias $sep $;
t { $sep = 1 }
t { [$;, $,, $\, $/, $/.frozen?, $/.equal?($-0), $/.equal?($/)] }

$; = "x"
t { ["axb c".split, "axbxc".split(nil, 2), "a b".split(" ")] }
t { %w[axb cxd].map(&:split) }
t { "axb".split { |s| print s } }
$; = /(x)/
t { "axb".split }
comma = Object.new
def comma.to_str = ","
t { $; = comma; [$;, "a,b c".split] }
t { $/ = comma }
t { $, = comma }
def comma.to_str = 1
t { $-F = comma }
$; = nil
t { "a b".split }

$/ = "x"
t { ["axbx".chomp, "ab\n".chomp, "ab\n".chomp("\n"), "axbx".lines, "axbx".lines(chomp: true)] }
t { ["axb".each_line.to_a, "axb".each_line(chomp: true).to_a, "axb".each_line.with_index.to_a] }
t { a = []; "axb".each_line { |l| a << l }; a }
t { [io("axbxc").readlines, io("axb").readline, io("axb").gets(1), io("axb").gets(nil), io("axb").gets("b")] }
t { [io("axb").gets(chomp: true), io("axb").each_line.to_a, io("axb").readlines(1), io("a\nb").gets] }
t { [StringIO.new("axb").gets, StringIO.new("axb").readlines] }
path = "/tmp/fx_separator_gvars_#{$$}"
File.write(path, "1x2")
t { [File.readlines(path), File.foreach(path).to_a, File.open(path) { |f| f.gets }] }
File.delete(path)
t { $/ << "y" }
s = +"q"
$/ = s
s << "r"
t { [$/, $/.equal?(s), s.frozen?] }
$/ = ""
t { ["a\n\n\nb\nc".lines, io("a\n\n\nb\nc").readlines] }
$/ = nil
t { [$/, "a\nb\n".lines, "a\n".chomp, io("a\nb").gets] }
$/ = "\n"
t { ["a\nb".lines, "a\r\n".chomp] }

$, = "-"
$\ = "!\n"
t { [[1, [2, 3]].join, [1, 2].join(nil), [1, 2].join("+")] }
print 1, 2
$stdout.print "a", "b"
$_ = "last"
print
