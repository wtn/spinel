# The warn of a module that Warning extends counts from the extend
$stderr = $stdout
module Hook
  def warn(message, category: nil)
    puts "hook #{message.inspect} #{category.inspect}"
  end
end
warn "a"
module Warning
  extend Hook
end
warn "b", category: :experimental
