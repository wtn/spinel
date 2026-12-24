# system(*cmd, h): a variable last argument of a splat call is the options where it is a Hash
require "tmpdir"
$stdout.sync = true
path = File.join(Dir.tmpdir, "spinel_system_opts_#{Process.pid}")
two = ["sh", "-c", "echo out; echo err >&2"]
h = { out: path, err: :out }
p system(*two, h)
p File.read(path)
@h = { err: [:child, :out], out: path }
p system(*two, @h)
p File.read(path)
word = "tail"
p system(*["sh", "-c", "echo $0 > " + path], word)
p File.read(path)
def run(*cmd, opts) = system(*cmd, opts)
p run("sh", "-c", "echo in >&2", { err: path })
p File.read(path)
def t
  yield
rescue ArgumentError => e
  e.message
end
p t { system(*two, out: [:child, :err], err: [:child, :out]) }
p t { system(*two, err: [:child, :out], out: [:child, :err]) }
p t { system(*two, [:out, :err] => [:child, :err]) }
p t { system(*two, out: [:child, 3], 3 => [:child, :err], err: [:child, :out]) }
p t { system(*two, 3 => [:child, :out], out: [:child, 3]) }
p t { Process.wait(spawn(*two, out: [:child, :err], err: [:child, :out])) }
File.delete(path)
# a last variable which holds no Hash is an argument, with the plain system's conversions and errors
class Word; def to_str = "word"; end
def u
  yield
rescue ArgumentError, TypeError => e
  "#{e.class}: #{e.message}"
end
cmd = ["echo", "a"]
w = Word.new
p u { system(*cmd, w) }
[[1], nil, 1.5, true, 5].each { |v| p u { system(*cmd, v) } }
none = []
[nil, true, [1]].each { |v| p u { system(*none, v) } }
# an option CRuby lacks raises, from a variable too
bad = { zork: 1 }
p u { system("echo", *["m"], bad) }
p u { system("echo", "m", zork: 1) }
p u { system({ "QV" => "en" }, *[{ "QV" => "ev" }, "true"], bad) }
