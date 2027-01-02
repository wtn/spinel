# Warning.warn is an instance method of Warning that Warning extends: super
# finds it from the program's own method and from a module that is mixed in
$stderr = $stdout
module Hook
  def warn(message, category: nil)
    print "hook "
    super
  end
end
Warning.extend(Hook)
warn "a"
warn "b", category: :experimental
warn "off", category: :deprecated
Warning.warn("c\n")
Warning.warn("off\n", category: :deprecated)
puts
module Warning
  def self.warn(message, category: nil)
    print "own #{category.inspect} "
    super(message.upcase, category: category)
  end
end
warn "d"
warn "e", category: :experimental
module Front
  def warn(message, **options)
    print "front #{options} "
    super
  end
end
Warning.singleton_class.prepend(Front)
warn "f"
warn "g", category: :experimental
p Warning.instance_methods, Warning.method(:warn).unbind.class
