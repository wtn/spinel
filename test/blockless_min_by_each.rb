h = {a: 1, b: 2, c: 3}
a = [3, 1, 2]
x = [h, [[:z, 0]]][ARGV.size]
p x.min_by.each { |k, v| v }
p x.max_by.each { |k, v| v }
p x.public_send(:min_by).each { |k, v| v }
p h.minmax_by.each { |k, v| v }
p h.min_by(2).each { |k, v| v }
p h.max_by(2).each { |k, v| v }
p a.minmax_by.each { |v| v }
p a.min_by(2).each { |v| v }
p a.max_by(2).each { |v| v }
p a.min_by(2).class
p h.minmax_by.class
