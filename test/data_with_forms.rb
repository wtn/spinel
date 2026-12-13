# Data#with: a positional argument is an ArgumentError, a to_str key names a member, and the copy runs initialize
def t(l); r = yield; puts "#{l}: #{r.inspect.gsub(/0x\h+/, "0xX")}"; rescue Exception => e; puts "#{l}: #{e.class}: #{e.message.gsub(/0x\h+/, "0xX")}"; end
P = Data.define(:x, :y)
class K; def to_str = "x"; end
class N; end
class Q < Data.define(:a, :b)
  def initialize(a:, b: 5) = super(a: a * 2, b: b)
end
class R < Data.define(:a)
  def initialize(a:)
    $log << a
    super
  end
end
$log = []
v = P.new(x: 1, y: 2)
h = {y: 3}
t(__LINE__) { v.with(y: 3) }
t(__LINE__) { v.with(**h) }
t(__LINE__) { v.with("y" => 3) }
t(__LINE__) { v.with(**{"y" => 3}) }
t(__LINE__) { v.with(K.new => 9) }
t(__LINE__) { v.with(**{K.new => 9}) }
t(__LINE__) { v.with }
t(__LINE__) { v.with.equal?(v) }
t(__LINE__) { v.with(1) }
t(__LINE__) { v.with(1, 2) }
t(__LINE__) { v.with({y: 3}) }
t(__LINE__) { v.with(z: 3) }
t(__LINE__) { v.with(y: 3, z: 4) }
t(__LINE__) { v.with(x: 7, y: 8) }
t(__LINE__) { v.with(N.new => 1) }
t(__LINE__) { v.with(**{1 => 2}) }
t(__LINE__) { v.with(y: 3).frozen? }
t(__LINE__) { v.with(y: 3).equal?(v) }
t(__LINE__) { v }
t(__LINE__) { Q.new(a: 1).with(a: 4) }
t(__LINE__) { Q.new(a: 1).with(b: 9) }
t(__LINE__) { Q.new(a: 1).with }
t(__LINE__) { R.new(a: 1).with(a: 2); $log }
t(__LINE__) { $log.clear; R.new(a: 1).with; $log }
t(__LINE__) { Q.new(a: 1).with(c: 1) }
t(__LINE__) { Q.new(a: 1).with(1) }
t(__LINE__) { v.with(1, y: 3) }
t(__LINE__) { v.with(1, 2, y: 3) }
t(__LINE__) { v.with(nil) }
t(__LINE__) { v.with(**{}) }
t(__LINE__) { v.with(**{}).equal?(v) }
a = [1]
t(__LINE__) { $log.clear; v.with(($log << 1; 2)) }
t(__LINE__) { $log }
