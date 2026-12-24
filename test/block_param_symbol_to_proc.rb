# A block's parameter that is nil in one call and a Symbol or a Proc in
# another, given as a block argument and asked for its to_proc
def z
  yield nil
  yield :size
end
z { |x| p ["ab"].map(&x) if x }
z { |x| p x.to_proc.call("ab") if x }
z { |x| p ["ab", "c"].map(&x.to_proc) if x }
z { |x| (q = x.to_proc; p q.call("abc")) if x }
z { |x| begin; p x.to_proc.call("abcd"); rescue NoMethodError => e; p e.class; end }

def bc(&b)
  b.call(nil)
  b.(:upcase)
end
bc { |x| p %w[a b].map(&x) if x }

def ie(&b)
  instance_exec(:size, &b)
  instance_exec(nil, &b)
end
ie { |x| p x.to_proc.call([1, 2, 3]) if x }

def pair
  yield [1, nil]
  yield 2, :size
end
pair { |n, x| p n, x && ["abc"].map(&x) }

def mixed
  yield nil
  yield :size
  yield 3
  yield ->(q) { q * 2 }
end
mixed { |x| p ["ab"].map(&x) if x.is_a?(Symbol) || x.is_a?(Proc) }

def lam
  yield ->(q) { q * 2 }
end
lam { |x| p ["ab"].map(&x), x.call(4), x.call(1.5) }

class Up
  def run(f) = f.call("ab")
end
class Down < Up
  def run(n) = super(->(q) { q * n })
end
p Down.new.run(3)
