# true and false yield values of different kinds to one block
class TrueClass; def gv(a) = yield(1); def one = yield([1, 2]); end
class FalseClass; def gv(a) = yield([1, 2]); def one = yield({ a: 1 }); end
b = [true, false]
b.each { |z| begin; p(z.gv(1) { |x| x }); rescue => e; p e.class; end }
z = ARGV.size == 0
p(z.gv(1) { |x| x })
z = ARGV.size == 1
p(z.gv(1) { |x| x << "s" if x.is_a?(Array); x })
p(z.one { |x| x[:b] = 2 if x.is_a?(Hash); x })
