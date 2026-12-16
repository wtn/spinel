# A Symbol a reader answers is a block argument when only a writer, a setter
# or a boxed receiver gives it, and over a chain yielding two values it is
# sent with both.
class Acc; attr_reader :w; attr_writer :w; end
a = Acc.new
a.w = :reverse
p %w[ab cd].map(&a.w)

class Cfg; attr_accessor :m; end
cf = Cfg.new
cf.m = :reverse
p %w[ab cd].map(&cf.m)

class Setter; attr_reader :w; def w=(v); @w = v; end; end
st = Setter.new
st.w = :upcase
p %w[ab].map(&st.w)

class Hk; attr_reader :sel; def initialize = @sel = nil; def set(k) = @sel = k; end
h = Hk.new
h.set(:to_s)
p [1, 2].map(&h.sel)

class Col; attr_reader :key; def initialize(key: :upcase) = @key = key; end
ks = [Col.new(key: :upcase), Col.new(key: :length)][ARGV.size]
p %w[ab].map(&ks.key)

class Sz; attr_reader :key; def initialize; @key = :size; end; end
z = Sz.new
k = z.key
begin
  p [1, 2].each_with_object([]).map(&k)
rescue ArgumentError
  puts "ArgumentError"
end
begin
  p [1, 2].each_with_object([]).map(&z.key)
rescue ArgumentError
  puts "ArgumentError"
end
