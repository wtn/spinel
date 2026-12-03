# a forwarded splat into each on a value of several classes, where a
# Struct.new class has its own each: the Struct takes the arguments, and an
# Array raises
Pt = Struct.new(:x, :y) do
  def each(step = 1, &b) = [x, y].each { |v| b.call(v * step) }
end
class Box
  def initialize(o) = @o = o
  def ea(*a) = (r = []; @o.each(*a) { |v| r << v }; r)
end
def ea_r(o, *a) = (Box.new(o).ea(*a) rescue [$!.class, $!.message])
p ea_r(Pt.new(1, 2), 10), ea_r(Pt.new(1, 2)), ea_r([5]), ea_r([5], 1)
