class Cfg
  attr_accessor :m
end
cf = Cfg.new
cf.m = :reverse
p %w[ab cd].map(&cf.m)

class Hk
  attr_reader :sel

  def initialize = @sel = nil
  def set(k) = @sel = k
end
h = Hk.new
h.set(:to_s)
p [1, 2].map(&h.sel)

class Col
  attr_reader :key

  def initialize(key: :upcase) = @key = key
end
ks = [Col.new(key: :upcase), Col.new(key: :length)][ARGV.size]
p %w[ab].map(&ks.key)

class Wr
  attr_reader :w
  attr_writer :w
end
w = Wr.new
w.w = :reverse
p %w[ab].map(&w.w)

class Both
  attr_accessor :fn
end
b = Both.new
b.fn = ->(s) { s + "!" }
p %w[a b].map(&b.fn)
b.fn = :upcase
p %w[a b].map(&b.fn)

class Inner
  attr_reader :sym

  def initialize(sym) = @sym = sym
end
class Outer
  def initialize(sym) = @in = Inner.new(sym)

  def run(list) = list.map(&@in.sym)
end
p Outer.new(:succ).run([1, 2])
