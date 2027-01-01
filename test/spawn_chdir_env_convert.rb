# spawn, system, exec and IO.popen convert the path of chdir: through to_path
# or to_str, and each name and value of the environment through to_str, before
# a redirection is opened.
class Dir1
  def initialize(path) = @path = path
  def to_path = @path
end

class Text
  def initialize(text) = @text = text
  def to_str = @text
end

class Plain
end

$stdout.sync = true

def t(label)
  r = yield
  Process.wait(r) if r.is_a?(Integer)
  puts "#{label}: #{$?.exitstatus}"
rescue StandardError => e
  puts "#{label}: #{e.class} #{e.message}"
end

t("to_path") { spawn("pwd", chdir: Dir1.new("/")) }
t("to_str") { spawn("pwd", chdir: Text.new("/")) }
t("Dir") { spawn("pwd", chdir: Dir.new("/")) }
t("system") { system("pwd", chdir: Dir1.new("/")) ? nil : raise }
t("popen") { puts IO.popen("pwd", chdir: Dir1.new("/"), &:read) }
t("exec") { fork { exec("pwd", chdir: Dir1.new("/")) } }
t("missing") { spawn("pwd", chdir: Dir1.new("/nonesuch")) }
t("no path") { spawn("pwd", chdir: Plain.new) }
t("nil") { spawn("pwd", chdir: nil) }
t("null") { spawn("pwd", chdir: "/\0x") }

t("value") { spawn({ "SP_A" => Text.new("v") }, "echo $SP_A") }
t("name") { spawn({ Text.new("SP_A") => "n" }, "echo $SP_A") }
t("last wins") { spawn({ Text.new("SP_A") => "one", "SP_A" => "two", Text.new("SP_B") => nil }, "echo $SP_A$SP_B") }
t("system env") { system({ Text.new("SP_A") => Text.new("s") }, "echo $SP_A") ? nil : raise }
t("popen env") { puts IO.popen({ "SP_A" => Text.new("p") }, "echo $SP_A", &:read) }
t("equals") { spawn({ Text.new("A=B") => "x" }, "echo") }
t("null value") { spawn({ "SP_A" => "x\0y" }, "echo") }
t("no string") { system({ "SP_A" => Plain.new }, "echo") }

kept = "spawn_chdir_env_convert.#{$$}"
File.write(kept, "kept")
t("bad chdir") { spawn("pwd", out: kept, chdir: Plain.new) }
t("bad env") { spawn({ "SP_A" => 1 }, "pwd", out: kept) }
puts File.read(kept)
File.delete(kept)
