require "stringio"
module Collect
  SEEN = []
  def warn(message, category: nil, **rest)
    SEEN << [message, category]
    super unless message.start_with?("drop")
  end
end
Warning.extend(Collect)
old = $stderr
$stderr = StringIO.new
warn "keep"
warn "drop me"
warn "exp", category: :experimental
text = $stderr.string
$stderr = old
p text, Collect::SEEN
