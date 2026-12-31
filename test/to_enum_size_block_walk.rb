# a block written on a to_enum with a size block runs, for a boxed receiver and a program object too
class Two
  def each
    yield 1
    yield 2
    self
  end
  def own = to_enum(:each) { 5 }.each { |v| p [:own, v] }
end

a = [[3, 4], "x"][ARGV.size]
h = [{ a: 1 }, "x"][ARGV.size]
o = [Two.new, "x"][ARGV.size]
q = Two.new

a.to_enum(:each) { 5 }.each { |v| p v }
h.to_enum(:each) { 5 }.each { |k, v| p [k, v] }
o.to_enum(:each) { 5 }.each { |v| p v }
q.to_enum(:each) { 5 }.each { |v| p v }
q.own
a.to_enum(:each) { |*r| 5 }.each(&method(:p))
q.to_enum(:each) { 5 }.each_entry { |v| p v }
p a.to_enum(:each) { 5 }.each { |v| break v * 10 }
p q.to_enum(:each) { 5 }.each { |v| break v * 10 }
p a.to_enum(:each) { 5 }.map { |v| v + 1 }, q.to_enum(:each) { 5 }.map { |v| v + 1 }

# a block that is handed the Enumerator reads its size
a.to_enum(:each) { 5 }.tap { |e| p e.size }
p q.to_enum(:each) { 6 }.then { |e| e.size }
p [3, 4].to_enum(:each) { 7 }.then { |e| [e.size, e.to_a] }
e = a.to_enum(:each) { 8 }
e.each { |v| p v }
p e.size

class Enumerator
  def own_size = yield(size)
end
p q.to_enum(:each) { 5 }.send(:then) { |x| x.size }
p [3, 4].to_enum(:each) { 6 }.public_send(:then) { |x| x.size }
p a.to_enum(:each) { 7 }.own_size { |n| n }, q.to_enum(:each) { |*r| r.size + 8 }.own_size { |n| n }
p [3, 4].to_enum(:map) { 9 }.with_index { |v, i| v * i }, [3, 4].to_enum(:select) { 9 }.each { |v| v > 3 }
