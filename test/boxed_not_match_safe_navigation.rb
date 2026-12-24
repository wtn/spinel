class Other
  def =~(x) = 7
end
def pattern
  puts "pattern"
  /z/
end
["a", nil].each { |o| p(o&.!~(pattern)) }
