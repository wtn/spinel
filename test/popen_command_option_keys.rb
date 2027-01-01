# The options in IO.popen's command Array are checked as spawn's are, before the mode and the other options.
def try
  yield
rescue ArgumentError => e
  e.message
end

def run(*command, **options) = try { IO.popen(*command, **options) { |io| io.read } }

p run(["echo", "a", { bogus: 1 }])
p run(["echo", "a", { mode: "r" }])
p run(["echo", "a", { exception: true }])
p run(["echo", "a", { true => 1 }])
p run(["echo", "a", { rlimit_foo: 1 }])
p run([{ "A" => "b" }, "echo", "a", { bogus: 1 }])
p run(["echo", "a", { bogus: 1 }], bogus: 2)
p run(["echo", "a", { bogus: 1 }], err: :close)
p(try { IO.popen(["echo", { bogus: 1 }], "q") { } })
p(try { IO.popen(["cat", { bogus: 1 }], "r+") { } })
p(try { IO.popen(["echo", "a", { bogus: 1 }]).read })
p run("echo a", bogus: 1)
p run(["echo", "a"], bogus: 1)
p run(["sh", "-c", "echo a >&2", { err: :out }])
p run(["pwd", { chdir: "/", umask: 18, unsetenv_others: false }])
