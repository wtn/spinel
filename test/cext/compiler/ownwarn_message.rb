require_relative "ownwarn"

def Warning.warn(message)
  puts "one #{message.sub(/^\S+:\d+: /, "").inspect}"
end

[false, true, nil].each do |verbose|
  [false, true].each do |on|
    $VERBOSE = verbose
    Warning[:deprecated] = on
    Warning[:experimental] = on
    puts "#{verbose.inspect} #{on}"
    OwnWarn.warn("warn")
    OwnWarn.warning("warning")
    OwnWarn.category_warn("category_warn")
    OwnWarn.category_warning("category_warning")
    OwnWarn.none_warn("none")
  end
end
