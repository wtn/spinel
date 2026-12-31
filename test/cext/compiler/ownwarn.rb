require_relative "ownwarn"

module Warning
  def self.warn(message, category: nil)
    raise ArgumentError, "raised" if message.include?("raise")
    puts "own #{message.sub(/^\S+:\d+: /, "").inspect} #{category.inspect}"
  end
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

$VERBOSE = false
begin
  OwnWarn.warn("raise")
rescue ArgumentError => e
  puts e.message
end
