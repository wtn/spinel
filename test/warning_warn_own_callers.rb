def Warning.warn(m, category: nil) = puts("own #{m.inspect}")
class Log
  def warn(m) = puts("log #{m}")
  def go = warn("in log")
end
class Plain
  def go = warn("in plain")
  def self.go = warn("in self")
end
module Mix
  def go2 = warn("in mix")
end
class Plain
  include Mix
end
Log.new.go
Log.new.warn("direct")
Plain.new.go
Plain.go
Plain.new.go2
class Sub < Log
  def go = super
end
Sub.new.go
[1].each { warn "block" }
-> { warn "lambda" }.call
Thread.new { warn "thread" }.join
class Text
  def to_s = "text"
end
warn Text.new
begin
  raise "x"
rescue => e
  warn e
  warn e.message
end
at_exit { warn "exit" }
def note(...) = warn(...)
note("a", "b")
note("c", category: :experimental)
def star(*a, **k) = warn(*a, **k)
star("d", "e")
star("f", category: :experimental)
def anon(*, **) = warn(*, **)
anon("g")
def blk(&b) = warn("h", &b)
blk { 1 }
