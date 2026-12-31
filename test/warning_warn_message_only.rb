$stderr = $stdout
def Warning.warn(m)
  puts "one #{m.inspect}"
end
warn "x"
warn "skip", "y"
warn "dep", category: :deprecated
warn "exp", category: :experimental
puts "end"
