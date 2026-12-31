# dup and clone(freeze:) of nil, true, false, a Symbol and each kind of number
def t(l)
  puts "#{l} #{yield.inspect}"
rescue StandardError => e
  puts "#{l} #{e.class}: #{e.message}"
end
def fwd(x, **o) = x.clone(**o)
[1, -1.5, Float::NAN, 1r, 2**70, 2i, nil, true, false, :a, :"a b#{1}", 1.0e300, Rational(2**70, 3), Complex(1.5, 2r)].each do |x|
  t(:dup) { x.dup }
  t(:dupe) { x.dup.equal?(x) }
  t(:clone) { [x.clone, x.clone.equal?(x), x.clone.frozen?] }
  t(:ct) { [x.clone(freeze: true), x.clone(freeze: true).equal?(x)] }
  t(:cn) { x.clone(freeze: nil) }
  t(:cf) { x.clone(freeze: false) }
  t(:c1) { x.clone(freeze: 1) }
  t(:ck) { x.clone(frozen: 1) }
  t(:ce) { x.clone(**{}) }
  t(:cw) { fwd(x, freeze: true) }
  t(:cs) { x.send(:clone, freeze: true) }
  t(:cp) { x.public_send(:dup) }
  t(:cm) { x.method(:clone).call(freeze: true) }
  t(:cu) { x.method(:dup).unbind.bind(x).call }
  t(:cy) { [x].map(&:clone) }
  t(:a1) { x.clone(1) }
  t(:a2) { x.dup(1) }
  t(:a3) { x.dup(freeze: true) }
  t(:sn) { x&.clone(freeze: true) }
  t(:cb) { x.clone(freeze: true) { 1 } }
  t(:rt) { [x.respond_to?(:dup), x.respond_to?(:clone)] }
  t(:ow) { [x.method(:dup).owner, x.method(:clone).owner, x.method(:clone).arity] }
end
