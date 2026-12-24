# A method that hands its block on to a Hash's iterator and calls it too:
# the method is spliced into its caller, where the block has no variable
module Enumerable
  def mapped(i = 0, &b) = [map(&b), b.call(1, 2)]
  def called(&b) = [b.call(1, 2), flat_map(&b)]
end
h = {a: 1, b: 2}
p h.mapped { |x, y| [x, y] }
p h.mapped { |x| [x] }, h.mapped { |*r| r }, h.mapped { |x, *r| [x, r] }
p h.mapped { |x, y = 7| [x, y] }, h.mapped { |(x, y), z| [x, y, z] }
p h.mapped { [_1, _2] }, h.mapped { [_1] }, h.mapped { [it] }, h.mapped { 3 }
p h.called { |x, y, k: 3| [x, y, k] }
p h.mapped(&->(x, y) { [x, y] }), h.mapped(&proc { |x, y| [y, x] })
def pair(x, y) = [y, x]
p h.mapped(&method(:pair))

p({1 => "a"}.mapped { |x, y| [y, x] }, {"k" => 2.5}.called { |x, y| [y, x] })
p [[1, 2], [3, 4]].mapped { |x, y| [y, x] }

def outside(h, &b) = [b.call(1, 2), h.map(&b), h.find(&b)]
p outside(h) { |x, y| [x, y] }

class Holder
  def initialize(h) = @h = h
  def run(&b)
    r = @h.map(&b)
    r << b.call(5, 6) unless b.nil?
    r
  end
  def twice(&b) = [@h.map(&b), @h.filter_map(&b), (yield 1, 2)]
end
p Holder.new(h).run { |k, v| "#{k}#{v}" }
p Holder.new(h).twice { |k, v| v }
