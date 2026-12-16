# warn(uplevel: 1) in a module's method that a class includes: the
# warning names the caller's line

module Helpers
  def parse_multipart
    warn "parse_multipart is deprecated", uplevel: 1
    :parsed
  end
end

class Request
  include Helpers

  def run = parse_multipart
end

r = Request.new
p r.parse_multipart
p r.run
