# Marshal.load of an exception: its class, message, backtrace, cause, instance variables and the fields of its builtin class
def t(n); r = yield; puts "#{n} #{r.inspect}"; rescue Exception => e; puts "#{n} !#{e.class}: #{e.message}"; end
def rt(x) = Marshal.load(Marshal.dump(x))
class Failed < StandardError; def initialize(a) = (super("m"); @a = a); attr_reader :a; end
class Plain < ArgumentError; end
class KE < KeyError; attr_accessor :z; end
class Ex4 < SystemExit; end
class EN < Errno::ENOENT; end
module Mo; class In < IOError; def initialize(x, y) = (@x = x; @y = y; super("in #{x}")); attr_reader :x, :y; end; end
t(1) { rt(RuntimeError.new("x")) }
t(2) { e = rt(Failed.new(3)); [e, e.a, e.backtrace, e.class, e.message] }
t(3) { rt(Plain.new("p")) }
t(4) { e = rt(KE.new("k", receiver: {a: 1}, key: :b)); e.z = 4; [e, e.key, e.receiver, e.z, rt(e).z] }
t(5) { e = rt(Mo::In.new([1, 2], "s")); [e, e.x, e.y] }
t(6) { e = rt(KeyError.new("x")); e.key }
t(7) { e = rt(KeyError.new("x")); e.receiver }
t(8) { rt(KeyError.new("x", key: nil, receiver: 2)).then { |e| [e.key, e.receiver] } }
t(9) { rt(NameError.new("x", :n)).name }
t(10) { rt(NoMethodError.new("x", :n, [1, "s"])).then { |e| [e.name, e.args, e.private_call?] } }
t(11) { rt(NameError.new("x", :n, receiver: 2)).receiver }
t(12) { rt(SystemExit.new(3, "q")).then { |e| [e.status, e.success?, e.message] } }
t(13) { rt(SystemExit.new).then { |e| [e.status, e.success?] } }
t(14) { rt(Errno::ENOENT.new("f")).then { |e| [e.errno, e.message, e.class, e] } }
t(15) { rt(EN.new("f")).then { |e| [e.errno, e.message, e.class] } }
t(16) { rt(SignalException.new("TERM")).then { |e| [e.signo, e.message, e] } }
t(17) { rt(Interrupt.new("i")).then { |e| [e.signo, e] } }
t(18) { rt(UncaughtThrowError.new(:t, 3, "m")).then { |e| [e.tag, e.value, e.message] } }
t(19) { begin; raise Failed.new(7); rescue => e; x = rt(e); [x, x.a, x.backtrace.class, x.backtrace == e.backtrace]; end }
t(20) { begin; begin; raise "in"; rescue; raise Failed.new([8]); end; rescue => e; x = rt(e); [x, x.a, x.cause, x.cause.class, x.cause.message]; end }
t(21) { begin; begin; raise Failed.new(5); rescue; raise "out"; end; rescue => e; x = rt(e); [x, x.cause, x.cause.class, x.cause.a]; end }
t(22) { a = rt([StandardError.new("q"), 3, StandardError.new]); [a, a[2].message] }
t(23) { e = RuntimeError.new("s"); a = rt([e, e]); a[0].equal?(a[1]) }
t(24) { m = +"msg"; e = RuntimeError.new(m); a = rt([m, e]); [a[1].message.equal?(a[0]), a] }
t(25) { e = Failed.new(1); h = rt({ e: e, k: [e] }); [h, h[:e].equal?(h[:k][0])] }
t(26) { raise rt(Failed.new(9)) }
t(27) { begin; raise rt(Failed.new(9)); rescue Failed => e; e.a; end }
t(28) { begin; raise rt(Plain.new("z")); rescue ArgumentError => e; [e, e.class, e.is_a?(Plain)]; end }
t(29) { rt(RuntimeError.new("")) }
t(30) { rt(RuntimeError.new("")).message }
t(31) { rt(RuntimeError.new("a\0b")).message }
t(32) { rt(RuntimeError.new("é\n")) }
t(35) { e = StandardError.new("b"); e.set_backtrace(["a:1", "b:2"]); x = rt(e); [x.backtrace, x == e, x.eql?(e)] }
t(36) { e = RuntimeError.new("iv"); e.instance_variable_set(:@q, [1]); x = rt(e); [x.instance_variable_get(:@q), x.instance_variables] }
t(37) { Marshal.load(Marshal.dump([Failed.new("s")]), freeze: true).then { |a| [a[0].frozen?, a[0].a.frozen?, a[0].message.frozen?] } }
t(38) { s = []; Marshal.load(Marshal.dump(Plain.new("s")), ->(x) { s << x.class; x }); s }
t(39) { Marshal.load(Marshal.dump(StandardError.new("w")), proc { |x| x }) }
t(40) { rt(NoMatchingPatternKeyError.new("m", matchee: {a: 1}, key: :b)).then { |e| [e.matchee, e.key] } }
t(41) { begin; [1].each.tap { |x| x.next; x.next }; rescue StopIteration => e; rt(e).result; end }
t(42) { begin; { a: 1 }.fetch(:zz); rescue KeyError => e; x = rt(e); [x.key, x.receiver, x.message]; end }
t(43) { begin; 5.nope(1); rescue NoMethodError => e; x = rt(e); [x.name, x.args, x.message]; end }
t(44) { begin; Integer("zz"); rescue => e; rt(e); end }
t(45) { begin; exit 4; rescue SystemExit => e; rt(e).status; end }
t(46) { rt(Ex4.new(2, "m")).then { |e| [e.status, e, e.class] } }
t(47) { rt(FrozenError.new("fz", receiver: [1])).receiver }
t(49) { [Marshal.dump(Failed.new(3)), Marshal.dump(KE.new("k", key: 1, receiver: 2)), Marshal.dump(Ex4.new(2, "m")), Marshal.dump(NameError.new), Marshal.dump(EN.new("f"))] }
t(50) { c = 0; 300.times { |i| c += rt(Failed.new([i, "s#{i}"])).a[0] }; c }
class KeyError; def hint = "h#{key}"; attr_accessor :extra; end
class StandardError; def std = 1; end
An = Class.new(StandardError) { attr_accessor :k; def initialize(k) = (@k = k; super("an")) }
Bn = Class.new(RuntimeError)
class Ow < StandardError; def message = "own #{@b.inspect}"; def initialize(b = nil) = (@b = b; super()); end
class Sub < An; end
class Num < StandardError; def initialize(i, f, s, a) = (@i = i; @f = f; @s = s; @a = a; super("n")); attr_reader :i, :f, :s, :a; end
class Par < StandardError; attr_reader :c; def initialize(c) = (@c = c; super("par")); end
t(11) { e = rt(KeyError.new("k", key: 3, receiver: 4)); [e.hint, e.std, e.key] }
t(12) { e = KeyError.new("k", key: 3); e.extra = [1]; rt(e).extra }
t(13) { e = rt(An.new(5)); [e, e.k, e.class, e.std] }
t(14) { e = rt(Bn.new("b")); [e, e.class, e.std] }
t(15) { e = rt(Sub.new(6)); [e, e.k] }
t(16) { e = rt(Ow.new(2)); [e.message, e] }
t(17) { e = rt(Num.new(1, 2.5, "s", [1, 2])); [e.i, e.f, e.s, e.a, e] }
t(18) { e = rt(Num.new(nil, nil, nil, nil)); [e.i, e.f, e.s, e.a] }
t(19) { e = rt(Par.new(Par.new(nil))); [e.c, e.c.c, e.c.class] }
t(110) { x = Par.new(nil); y = Par.new([x]); e = rt([y, x]); e[0].c[0].equal?(e[1]) }
t(111) { Thread.new { rt(An.new("th")).k }.value }
t(113) { Marshal.load("\x04\bo:\x17UncaughtThrowError\n:\tmesg\"\x16uncaught throw %p:\abt[\x06I\"\x06l\x06:\x06ET:\btag:\azz:\nvaluei\t:\x11bt_locations[\x06i\x06").then { |e| [e, e.tag, e.value, e.message] } }
t(114) { Marshal.load("\x04\bo:\x11RuntimeError\a:\tmesg:\bsym:\abt0").message }
t(115) { Marshal.load("\x04\bo:\x11RuntimeError\x06:\abt0").message }
t(116) { Marshal.load("\x04\bo:\vInteger\x00") }
t(118) { b = Par.new(1); b.instance_variable_set(:@c, b); rt(b).then { |e| e.c.equal?(e) } }
t(120) { o = [rt(Bn.new("z")), rt(KeyError.new("q"))]; o.map { |x| case x when KeyError then :k when Bn then :b end } }
t(121) { e = An.new(1); e.instance_variable_set(:@zz, 7); x = rt(e); [x.instance_variables, x.instance_variable_get(:@zz)] }
t(122) { Marshal.load(Marshal.dump(RuntimeError.new("fr")), freeze: true).frozen? }
t(123) { begin; raise Bn, "cz"; rescue => e; x = rt(e); [x.class, x.backtrace.size == e.backtrace.size]; end }
t(124) { rt(Errno::EAGAIN.new).then { |e| [e.class, e.errno == Errno::EAGAIN::Errno] } }
t(125) { rt([ZeroDivisionError.new("a"), IOError.new, EOFError.new("e"), FloatDomainError.new("f"), RangeError.new, Encoding::UndefinedConversionError.new("u"), FiberError.new("q"), ThreadError.new("w"), RegexpError.new("x"), NoMemoryError.new("y"), Math::DomainError.new("g"), IO::EAGAINWaitReadable.new("v"), SecurityError.new("i"), SystemStackError.new("m"), ScriptError.new("n"), NotImplementedError.new("o"), LoadError.new("p"), ClosedQueueError.new("t")]) }
class Holder; attr_reader :e; def initialize(e) = @e = e; end
t(200) { h = Marshal.load(Marshal.dump(Holder.new([Failed.new(2)]))); [h.e, h.e[0].a] }
