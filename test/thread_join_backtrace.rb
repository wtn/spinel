# An exception which a join or a value raises again keeps the point where the
# thread raised.
def boom = raise("deep")
t = Thread.new do
  Thread.current.report_on_exception = false
  boom
end
def joined(t) = t.join
begin
  joined(t)
rescue => e
  puts e.backtrace.first
  p e.backtrace_locations.size > 0
end
begin
  t.value
rescue => e
  puts e.backtrace.first
end
u = Thread.new do
  Thread.current.report_on_exception = false
  raise ArgumentError, "in the block"
end
begin
  u.join(5)
  u.join
rescue ArgumentError => e
  puts e.backtrace.first
end
