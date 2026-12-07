# `new` with a block on a Class value that may be a Hash subclass with
# Hash's own initialize: the block is the instance's default proc, as
# `Hash.new { }` makes it, beside a subclass whose initialize passes its
# block to super; a `return` in it leaves the method around the call.

class PH < Hash; end
class PI < Hash
  def initialize(&b) = super(&b)
end

def mk(k) = k.new { |h, key| h[key] = key.to_s * 2 }
a = mk(PH)
p a[:ab], a, a.class
b = mk(PI)
p b[:cd], b.class
c = [PH, Hash].first.new { |h, key| "d#{key}" }
p c[:z], c.class, c.size
p mk(PH).default_proc.class
