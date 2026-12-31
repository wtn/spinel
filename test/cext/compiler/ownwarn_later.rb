require_relative "ownwarn"
require "stringio"

# What the block's warnings leave in $stderr, without CRuby's place
def errors
  $stderr = StringIO.new
  yield
  $stderr.string.gsub(/^\S+:\d+: /, "")
ensure
  $stderr = STDERR
end

def never
  def Warning.warn(message) = puts("never #{message}")
end

def setup
  def Warning.warn(message, category: nil)
    puts "own #{message.sub(/^\S+:\d+: /, "").inspect} #{category.inspect}"
  end
end

Warning[:deprecated] = true
p errors { OwnWarn.warn("a") }
p errors { OwnWarn.category_warn("b") }
begin
  raise "q"
  def Warning.warn(message, category: nil) = puts("skipped #{message}")
rescue => e
  p errors { OwnWarn.warn(e.message) }
end
setup
p errors { OwnWarn.warn("c") }
p errors { OwnWarn.category_warn("d") }
