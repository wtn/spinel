require_relative "ownwarn"
require "stringio"

class Log
  def warn(text) = puts("log #{text}")
end
Log.new.warn("other")

def caught
  $stderr = StringIO.new
  yield
  text = $stderr.string
  $stderr = STDERR
  puts text.gsub(/^\S+:\d+: /, "")
end
caught { OwnWarn.warning("default") }

[false, true, nil].each do |verbose|
  [false, true].each do |on|
    $VERBOSE = verbose
    Warning[:deprecated] = on
    Warning[:experimental] = on
    puts "#{verbose.inspect} #{on}"
    caught { OwnWarn.warn("warn") }
    caught { OwnWarn.warning("warning") }
    caught { OwnWarn.category_warn("category_warn") }
    caught { OwnWarn.category_warning("category_warning") }
    caught { OwnWarn.none_warn("none") }
  end
end
