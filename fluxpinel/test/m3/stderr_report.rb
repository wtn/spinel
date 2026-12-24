# the reports of an uncaught exception and of a thread go to the write of an
# assigned $stderr
require "stringio"

class Log
  def initialize(out) = @out = out
  def method_missing(name, *args) = name == :write ? args.each { @out.syswrite(it) } : super
  def respond_to_missing?(name, all = false) = name == :write || super
end

def child
  r, w = IO.pipe
  pid = fork do
    r.close
    yield w
  end
  w.close
  text = r.read
  r.close
  status = Process.wait2(pid)[1].exitstatus
  [status, text]
end

status, text = child { |w| $stderr = Log.new(w); raise ArgumentError, "boom" }
p status, text.include?("boom (ArgumentError)")

status, text = child do |w|
  $stderr = Log.new(w)
  Thread.new { raise "in thread" }.join
end
p status, text.include?("terminated with exception (report_on_exception is true):"),
  text.scan("in thread (RuntimeError)").size

io = StringIO.new
old = $stderr
$stderr = io
t = Thread.new { raise "kept" }
sleep 0.01 while t.alive?
$stderr = old
p io.string.include?("kept (RuntimeError)")

# a thread's report is written while the thread lives: the write may sleep or
# wait, join returns after it, and $! is the exception
lock = Mutex.new
seen = []
slow = Object.new
slow.define_singleton_method(:write) do |*parts|
  sleep 0.01
  lock.synchronize { seen << $!.class if parts.join.include?("slow (RuntimeError)") }
end
$stderr = slow
t = nil
lock.synchronize do
  t = Thread.new { raise "slow" }
  sleep 0.05
end
t.join rescue p $!.message
$stderr = old
p seen

# a write that kills its thread ends it; report_on_exception false writes nothing
killer = Object.new
def killer.write(*) = Thread.current.kill
$stderr = killer
t = Thread.new { raise "k" }
t.join
$stderr = old
p t.status

$stderr = slow
t = Thread.new do
  Thread.current.report_on_exception = false
  raise "quiet"
end
t.join rescue p $!.message
$stderr = old
p seen.size
