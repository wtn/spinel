# A Hash.new that is the last value of a block, which a yielding method
# answers, is a hash the call's result holds: the counter and the default
# block both work on it, as a literal {} does.
def via
  yield
end

g = via { Hash.new(0) }
g[:a] += 3
g[:b] += 1
p g, g.default

h = via { {} }
h[:x] = 1
p h

t = via { Hash.new { |hh, k| hh[k] = [] } }
t[:q] << 1
p t

c = [1, 2, 2].each_with_object(via { Hash.new(0) }) { |x, acc| acc[x] += 1 }
p c
