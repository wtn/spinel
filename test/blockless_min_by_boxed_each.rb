h = {a: 1, b: 2, c: 3}
a = [3, 1, 2]
r = (1..5)
x = [h, [[:z, 0]]][ARGV.size]
y = [a, [5]][ARGV.size]
z = [r, [1]][ARGV.size]
p x.minmax_by.each { |k, v| v }
p x.min_by(2).each { |k, v| v }
p x.max_by(2).each { |k, v| v }
p y.minmax_by.each { |v| v }
p y.min_by(2).each { |v| v }
p y.max_by(2).each { |v| -v }
p z.minmax_by.each { |v| -v }
p z.min_by(2).each { |v| -v }
p z.max_by(2).each { |v| -v }
p x.public_send(:minmax_by).each { |k, v| -v }
p y.min_by(2).class
p y.minmax_by.class
p y.min_by(2).map { |v| v * 2 }
