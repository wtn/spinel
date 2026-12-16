# A block that breaks, yielded where the value goes into an interpolation,
# an Array literal or a puts argument

def interp
  "<#{yield(1)}>"
end

def pair
  [yield(1), 2]
end

def show
  puts yield(1)
end

p(interp { |x| break x + 10 })
p(pair { |x| break x + 20 })
p(show { |x| break x + 30 })
p(interp { |x| break "s#{x}" })
p(pair { |x| break [x] })
