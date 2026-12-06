def t
  r = yield
  p r
rescue ArgumentError => e
  puts "AE #{e.message}"
rescue NoMethodError => e
  puts "NME #{e.name}"
end

# monomorphic target: reader/writer/alias, forwarder class has def of same name
class S
  attr_accessor :fmt
  attr_writer :w
  def initialize = (@fmt = :f0; @w = 0)
  def wv = @w
  def add(a, b = 2, *r, k: 3, **o, &blk) = [a, b, r, k, o, blk&.call]
  alias log add
  alias_method :afmt, :fmt
end
class F
  def initialize(s) = (@s = s)
  def fmt(...) = @s.fmt(...)
  def fmt=(...)
    @s.send(:fmt=, ...)
  end
  def w(...) = @s.send(:w=, ...)
  def log(...) = @s.log(...)
  def afmt(...) = @s.afmt(...)
end
s = S.new; f = F.new(s)
t { f.fmt }
t { f.fmt(1) }
t { f.fmt(k: 1) }
t { f.fmt { 1 } }
t { f.fmt = :f1; s.fmt }
t { f.afmt }
t { f.afmt(1) }
t { f.log(1) }
t { f.log(1, 5, 6, 7, k: 8, z: 9) { :b } }
t { f.log }
t { f.log(k: 1) }
t { f.log({a: 1}) }
a = [1, 2, 3]; h = {k: 7}
t { f.log(*a, **h) }
