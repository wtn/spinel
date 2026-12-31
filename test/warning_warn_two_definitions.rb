# Kernel#warn passes category: as the live definition of the own Warning.warn takes it, also from a method of Warning
$stderr = $stdout
def note(text) = warn(text, category: :experimental)
def Warning.warn(message) = puts("1 #{message.inspect}")
warn "a", category: :experimental
note("b")
def Warning.warn(message, category: nil)
  puts "2 #{message.inspect} #{category.inspect}"
  Kernel.warn("nested") if message == "c\n"
  super if message == "d\n"
end
warn "c", category: :experimental
note("d")
module Warning
  def self.note(text) = Kernel.warn(text)
end
Warning.note("e")
