# A def warn in module Warning is Warning.warn, and a prepended module is
# in front of it
$stderr = $stdout
module Warning
  def warn(message, category: nil)
    puts "own #{message.inspect} #{category.inspect}"
  end
end
warn "a"
warn "b", "c", category: :experimental
Warning.warn("d")
module Front
  def warn(message, category: nil)
    print "front "
    super
  end
end
Warning.prepend(Front)
warn "e"
