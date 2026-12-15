# a break or a return in the block of sort leaves the call with its value
p [3, 1, 2].sort { |a, b| break 6 }
x = [3, 1, 2]
p(x.sort! { |a, b| break 5 })
p x
p [3, 1, 2].sort { |a, b| break }
p({ b: 1, a: 2 }.sort { |a, b| break :h })
p (1..3).sort { |a, b| break 7 }

def sort_return(x) = x.sort { |a, b| return :ret }
p sort_return([3, 1])

# the block runs until the break
seen = []
p [4, 3, 2, 1].sort { |a, b| seen << [a, b]; break seen.size if seen.size == 2; a <=> b }
p [3].sort { |a, b| break 1 }
