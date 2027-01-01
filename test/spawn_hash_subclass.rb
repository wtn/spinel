# An instance of a subclass of Hash is spawn's options or environment, as a Hash is.
class Options < Hash
  def initialize(**given)
    super()
    given.each { |k, v| self[k] = v }
  end
end
class More < Options; end
class Env < Hash; end

def try
  yield
rescue ArgumentError, TypeError => e
  "#{e.class}: #{e.message}"
end

$stdout.sync = true
merged = Options.new(err: :out)
Process.wait(spawn("echo one >&2", merged))
Process.wait(Process.spawn("sh", "-c", "echo two >&2", More.new(err: :out)))
held = [merged, 1][ARGV.size]
Process.wait(spawn("echo three >&2", held))
list = ["echo four >&2", merged]
2.times { Process.wait(spawn(*list)) }
p list.size, merged

env = Env.new
env["NAME"] = "five"
Process.wait(spawn(env, "echo $NAME"))
Process.wait(spawn(env, "echo $NAME >&2", merged))
p IO.popen(env, "echo $NAME") { |io| io.read }
p IO.popen([env, "sh", "-c", "echo $NAME >&2", merged]) { |io| io.read }

unknown = Options.new(bogus: 1)
p try { spawn("true", unknown) }
p try { exec("true", unknown) }
p try { IO.popen(["true", unknown]) { } }
p try { spawn(env) }

pid = fork { exec("echo six >&2", merged) }
Process.wait(pid)
