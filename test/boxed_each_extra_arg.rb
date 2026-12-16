class Tool
  def each; yield 1; end
  def each_with_index(*a); yield 1, 0; end
  def reverse_each(*a); yield 1; end
end

def tryit(x) = (x.each(1) { |v| }; :noerr) rescue $!.class
def tryw(x) = (x.each_with_index(1) { |v, i| }; :noerr) rescue $!.class
def tryr(x) = (x.reverse_each(1) { |v| }; :noerr) rescue $!.class
def tryw2(x) = (x.each_with_index(1, 2) { |v, i| }; :noerr) rescue $!.class
def tryb(x) = (x.each(1); :noerr) rescue $!.class
def trye(x) = (x.each { |v| }; x.each_with_index { |v, i| }; x.reverse_each { |v| }; :ok) rescue $!.class

[[1, 2], {a: 1}, Tool.new].each do |o|
  p [o.class, tryit(o), tryw(o), tryr(o), tryw2(o), tryb(o), trye(o)]
end

x = [[1, 2], {a: 1}][ARGV.size]
p((x.each(1) { } rescue $!.class))
p((x.each_with_index(1) { } rescue $!.class))
p((x.reverse_each(1) { } rescue $!.class))
y = [[1, 2], "s"][ARGV.size]
p((y.each(1) { } rescue $!.class))
