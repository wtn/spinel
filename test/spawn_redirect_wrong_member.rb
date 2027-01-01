# spawn refuses a redirect whose Array key has a member that is no descriptor,
# and a close of a descriptor that is not open.
$stdout.sync = true

def t(label)
  r = yield
  Process.wait(r) if r.is_a?(Integer)
  puts "#{label}: #{$?.exitstatus}"
rescue StandardError => e
  puts "#{label}: #{e.class} #{e.message} #{$?&.exitstatus.inspect}"
end

t("group") { spawn("echo no", [:out, :err] => File::NULL) }
t("Symbol") { spawn("echo no", [:bogus, :err] => File::NULL) }
t("String") { spawn("echo no", ["out", :err] => File::NULL) }
t("nil") { spawn("echo no", [:err, nil] => :close) }
t("Array") { spawn("echo no", [[1], 2] => [File::NULL, "w"]) }
t("popen") { puts IO.popen("echo no", [:bogus, :err] => File::NULL, &:read) }

r, w = IO.pipe
t("open") { spawn("true", r => :close, w.fileno => :close) }
t("not open") { spawn("echo no", 200 => :close) }
t("group not open") { spawn("echo no", [201, 200] => :close) }
t("popen not open") { puts IO.popen("echo no", 200 => :close, &:read) }
t("given") { spawn("true", 200 => w) }
