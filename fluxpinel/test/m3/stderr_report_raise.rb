# A write that raises or throws while a thread's report is written leaves the
# report on the process's stderr, and the thread's own exception stays the one
# that join raises. CRuby does not return from such a join, so the output is
# in stderr_report_raise.rb.expected.
bad = [
  ->(*) { raise "in write" },
  ->(*) { throw :x },
  ->(*) { nil.zork },
  ->() { 1 },
  ->(*) { [1].each { raise Exception, "hard" } },
]
old = $stderr
bad.each do |write|
  out = Object.new
  out.define_singleton_method(:write, &write)
  $stderr = out
  t = Thread.new { raise ArgumentError, "boom" }
  t.report_on_exception = true
  sleep 0.05
  $stderr = old
  begin
    t.join
  rescue ArgumentError => e
    puts "join: #{e.class} #{e.message}"
  end
  p t.status, $!
end
