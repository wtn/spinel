# `next yield` where the outer block's value answers nothing: the next answers nil
def i; yield; end
def o
  i { next yield }
end

x = (o { puts "z" } rescue 77)
p x
p o { puts "w" }

seen = []
def twice; yield 1; yield 2; end
def pass
  twice { |n| next yield(n) }
end
pass { |n| print n, "\n" }
p o { raise ArgumentError } rescue p :rescued
