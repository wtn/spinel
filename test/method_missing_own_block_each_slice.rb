# A method_missing that hands its own &block on through __send__, and reads
# it in a super too, runs each_slice(n) and each_cons(n) on an Array or Hash
# target with the block, or without one when the caller gives none.
class Fwd < BasicObject
  include ::Kernel
  def initialize(o) = @d = o
  def get
    unless defined?(@d)
      return yield if block_given?
      raise "no target"
    end
    @d
  end
  def method_missing(m, *args, &block)
    r = true
    target = self.get { r = false }
    if r && target.respond_to?(m, false)
      target.__send__(m, *args, &block)
    else
      super(m, *args, &block)
    end
  end
end

class Lazy
  def initialize(o) = @d = o
  def get = @d || yield
  def method_missing(m, *args, &block)
    r = true
    target = get { r = false }
    if r
      target.__send__(m, *args, &block)
    else
      super(m, *args, &block)
    end
  end
  def respond_to_missing?(m, priv = false) = true
end

d = Fwd.new([4, 1, 3, 2])
p d.each_slice(2).to_a
p d.first(2)
p Lazy.new([4, 1, 3, 2]).each_slice(2).to_a
p Lazy.new([4, 1, 3, 2]).each_cons(2).to_a
Lazy.new([4, 1, 3, 2]).each_cons(3) { |x| p x }
p Lazy.new({ a: 1, b: 2, c: 3 }).each_slice(2).to_a
p(Lazy.new([1, 2, 3]).each_slice(2) { |a, b| p [a, b] })
begin
  Lazy.new(nil).each_slice(2)
rescue NoMethodError => e
  puts e.message[/undefined method '\w+'/]
end

def slices(a, &b) = a.each_slice(2, &b)
p slices([1, 2, 3, 4]).to_a
slices([1, 2, 3, 4]) { |x| p x }
p slices({ a: 1, b: 2, c: 3 }).to_a
