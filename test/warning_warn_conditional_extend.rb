# an extend under a run-time condition that does not hold leaves warn as it is
$stderr = $stdout
module Loud
  def warn(message, category: nil) = puts("loud #{message}")
end
module Warning
  extend Loud if ARGV.size > 2
end
warn "a"
