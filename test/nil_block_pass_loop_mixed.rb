def lp(q) = loop(&q)

q = [nil, proc { raise StopIteration }][ARGV.size]
p loop(&q).class
p lp(q).class
p lp(nil).class
r = [nil, proc { |*| nil }][ARGV.size]
e = loop(&r)
p e.class
