# remove_instance_variable of a name held in a variable, on a boxed receiver: the value, and CRuby's errors.
class C; def initialize = @a = 1; end
class D; def initialize = (@b = "x"; @c = [2]); end
S = Struct.new(:m) do
  def mark = @k = :s
end

def rm(o, n)
  p o.remove_instance_variable(n)
rescue NameError, FrozenError, TypeError => e
  puts "#{e.class}: #{e.message.sub(/0x\h+/, "X")}"
end
def box(x) = [x, 1][ARGV.size]

rm(box(C.new), :@a)
rm(box(C.new), "@a")
rm(box(D.new), :@b)
rm(box(D.new), :@c)
s = S.new(0)
s.mark
rm(box(s), :@k)
rm(box(C.new), :@b)
rm(box(D.new), :@zz)
rm(box(C.new), :zz)
rm(box(C.new), 1)
rm(box(C.new), nil)
rm(box(C.new).freeze, :@a)
rm(box(C.new).freeze, :@zz)
rm(box(C.new).freeze, :zz)
rm(box(3), :@a)
rm(box("s".dup), :@a)
rm(box("s".freeze), :@a)
rm(box(nil), :@a)
rm(box([1]), :@a)
rm(box(:s), :zz)
rm(box(Object.new), :@a)
o = Object.new
o.instance_variable_set(:@z, 5)
rm(box(o), :@z)
