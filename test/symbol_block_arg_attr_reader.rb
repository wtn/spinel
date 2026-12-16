class Cfg; attr_accessor :m; end
cf = Cfg.new
cf.m = :reverse
p %w[ab cd].map(&cf.m)
x = cf.m
p %w[ab cd].map(&x)

class Hk; attr_reader :sel; def initialize = @sel = nil; def set(k) = @sel = k; end
h = Hk.new
h.set(:to_s)
p [1, 2].map(&h.sel)

class Col; attr_reader :key; def initialize(key: :upcase) = @key = key; end
ks = [Col.new(key: :upcase), Col.new(key: :length)][ARGV.size]
p %w[ab].map(&ks.key)

class C; attr_reader :w; attr_writer :w; end
c = C.new
c.w = :reverse
p %w[ab].map(&c.w)
c.w = proc { |s| s + "!" }
p %w[ab].map(&c.w)
p %w[ab].map(&C.new.w).class
