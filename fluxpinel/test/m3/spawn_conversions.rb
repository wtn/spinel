# The conversions of system, spawn, exec and popen run ahead of the launch, in the order of CRuby, and an error of
# theirs is raised: system answers nil for a failed launch only.
class Text
  def initialize(text) = @text = text
  def to_str = (print "#{@text} "; @text)
end

class Dir_
  def initialize(path) = @path = path
  def to_path = (print "path "; @path)
end

class Missing
  def to_str = raise(Errno::ENOENT, "to_str")
  def to_path = raise(Errno::ENOENT, "to_path")
end

def show(label)
  puts "#{label}: #{yield.inspect}"
rescue SystemCallError, TypeError, ArgumentError => error
  puts "#{label}: #{error.class} #{error.message}"
end

bad = Missing.new
show("program") { system(bad) }
show("pair") { system([bad, "x"], "x") }
show("argv0") { system(["true", bad]) }
show("argument") { system("true", bad) }
show("chdir") { system("true", chdir: bad) }
show("value") { system({ "A" => bad }, "true") }
show("name") { system({ bad => "a" }, "true") }
show("exception false") { system(bad, exception: false) }
show("exception true") { system(bad, exception: true) }
show("spawn") { spawn("true", chdir: bad) }
show("popen") { IO.popen({ "A" => bad }, "true", &:read) }

# a failed launch
show("no command") { system("/nonexistent/command") }
show("converted, no command") { system(Text.new("/nonexistent/command")) }
show("no directory") { system("true", chdir: "/nonexistent") }
show("bad descriptor") { system("true", out: 99) }

# values that convert
env = { Text.new("AX") => Text.new("v"), "HOME" => nil }
line = 'test "$AX$HOME" = v -a "$PWD" = /'
show("system") { system(env, "sh", Text.new("-c"), line, chdir: Dir_.new("/")) }
show("system to_str") { system("test \"$PWD\" = /", chdir: Text.new("/")) }
show("spawn") { Process.wait(spawn(env, line, chdir: Dir_.new("/"))); $?.success? }
show("popen") { IO.popen(env, "echo $AX $PWD", chdir: Dir_.new("/"), &:read) }
$stdout.flush
show("exec") do
  Process.wait(fork { exec(env, Text.new("sh"), "-c", line, chdir: Dir_.new("/")) })
  $?.success?
end
p env.size, env.values.last

# values that do not
show("chdir nil") { system("true", chdir: nil) }
show("chdir Integer") { system("true", chdir: 1) }
show("chdir to_path") { system("true", chdir: Dir_.new(3)) }
show("chdir null") { system("true", chdir: "a\0b") }
show("value Integer") { system({ "A" => 1 }, "true") }
show("name Symbol") { system({ A: "1" }, "true") }
show("value null") { system({ "A" => "a\0b" }, "true") }
show("name equal") { system({ "A=B" => "a" }, "true") }

# a to_str that changes a String converted before it: the environment has the String, an argument is a copy
word = +"v"
change = Object.new
change.define_singleton_method(:to_str) { word.replace("w"); "x" }
show("copy") { system({ "A" => word, "B" => change }, 'test "$A$B" = wx') }
word.replace("v")
show("copy of an argument") { system("sh", "-c", 'test "$0$1" = vx', word, change) }

# a to_str that changes the environment Hash: the child has the pairs from before
[->(h) { h["CX"] = "c" }, ->(h) { h.clear }].each do |edit|
  pairs = { "AX" => nil, "BX" => "b" }
  value = Object.new
  value.define_singleton_method(:to_str) { edit.(pairs); "a" }
  pairs["AX"] = value
  show("changed Hash") { system(pairs, 'test "$AX$BX$CX" = ab') }
end
