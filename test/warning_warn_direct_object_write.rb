class Tee
  def initialize(io) = @io = io
  def write(*s) = @io.write("tee ", *s)
end
$stderr = Tee.new($stdout)
[nil, :experimental, :deprecated].each { |c| Warning.warn("t #{c.inspect}\n", category: c) }
s = "var\n"
Warning.warn(s)
begin
  Warning.warn([1, "s"][ARGV.size])
rescue TypeError => e
  puts e.class
end
warn "w", category: :experimental
