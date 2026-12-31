require "stringio"
class << Warning
  alias old_warn warn
  def warn(m, category: nil)
    old_warn("[" + m)
  end
end
$stderr = StringIO.new
warn "one"
Warning.warn("two\n")
x = $stderr.string
$stderr = STDERR
p x
