require_relative "ownwarn"
if ENV["OWNWARN_TEST_UNSET"]
  module Warning
    def self.warn(message, category: nil)
      puts "own #{message}"
    end
  end
end
require "stringio"
$stderr = StringIO.new
OwnWarn.warn("x")
text = $stderr.string
$stderr = STDERR
puts text.sub(/^\S+:\d+: /, "")
