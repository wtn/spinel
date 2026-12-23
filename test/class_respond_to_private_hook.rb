# A class held in a variable has its private methods with include_all, and asks its respond_to_missing? once.
class K; class << self; undef_method :puts; end; end
class J < K; end
module M; class << self; undef_method :puts; end; end
class Q; def self.puts(*) = 1; end
class R; class << self; undef_method :private; end; end
def r(k, n, a) = k.respond_to?(n, a)
n = ARGV.empty? ? :puts : :zork
i = ARGV.empty? ? :private : :zork
[K, J, M, Q, R, String].each { |k| p r(k, n, true), r(k, n, false), r(k, i, true) }
p K.respond_to?(:puts, true), J.respond_to?(:puts, true), M.respond_to?(:puts, true), R.respond_to?(:private, true)
class K2
  def self.respond_to_missing?(n, a = false) = n == :kk
  def self.respond_to?(n, a = false) = super
end
class H2; def self.respond_to_missing?(n, a = false) = n == :hh; end
class I2; def respond_to_missing?(n, a = false) = n == :ii; end
BX2 = [K2, H2, I2.new, 1]
BX2.each { |x| p x.respond_to?(:kk), x.respond_to?(:hh), x.respond_to?(:ii), x.respond_to?(:pp) }
class K3
  def self.respond_to_missing?(n, a = false); puts "rm #{n}"; false; end
  def self.respond_to?(n, a = false) = super
end
p [K3, 1][ARGV.size].respond_to?(:two)
class K4
  def self.respond_to_missing?(n, a = false) = n == :kk
  def self.respond_to?(n, a = false) = n == :own
end
class H4; def self.respond_to_missing?(n, a = false) = n == :hh; end
class I4; def respond_to_missing?(n, a = false) = n == :ii; end
BX4 = [K4, H4, I4.new, 1]
BX4.each { |x| p x.respond_to?(:kk), x.respond_to?(:hh), x.respond_to?(:ii), x.respond_to?(:own) }
class K5
  def self.hid = 1
  private_class_method :hid
  def self.respond_to?(n, a = false) = super
end
p K5.respond_to?(:hid, true), K5.respond_to?(:hid), K5.respond_to?(:private, true), K5.respond_to?(:define_method, true)
class L5; def self.respond_to?(n, a = false) = super(n, true); end
p L5.respond_to?(:puts), L5.respond_to?(:zork)
module K6; def self.respond_to?(n, a = false) = super; end
p K6.respond_to?(:puts, true)
p K6.respond_to?(:puts)
