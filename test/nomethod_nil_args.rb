class K
  def initialize; @a = nil; @x = nil; end
  def push1 = (@a.push(1) rescue [$!.args, $!.message])
  def push2 = (@a.push(1, 2) rescue [$!.args, $!.message])
  def first = (@a.first rescue [$!.args, $!.message])
  def effect = (@a.push((puts :arg; 1)) rescue [$!.args, $!.message])
  def fmt = (@x.format("a") rescue [$!.args, $!.message])
  def puts1 = (@x.puts(1) rescue $!.message)
  def sel = (@x.select(1, 2) rescue $!.message)
  def local(n) = (n.zork(1, "a") rescue [$!.args, $!.message])
end
k = K.new
p k.push1, k.push2, k.first, k.effect
p k.fmt, k.puts1, k.sel
p k.local(nil)

x = [nil, [1]][ARGV.size]
p((x.first rescue [$!.args, $!.message]))
y = [nil, "s"][ARGV.size]
p((y.upcase rescue [$!.args, $!.message]))
p NoMethodError.new("m").args
