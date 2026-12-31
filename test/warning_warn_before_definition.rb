# Kernel#warn writes to $stderr until the definition of the own Warning.warn runs
$stderr = $stdout
def note(text)
  warn text
end

def setup
  def Warning.warn(message, category: nil)
    puts "own #{message.inspect} #{category.inspect}"
  end
end
warn "a", category: :experimental
note("b")
begin
  raise "q"
rescue => e
  warn e.message
end
setup
warn "c"
note("d")
