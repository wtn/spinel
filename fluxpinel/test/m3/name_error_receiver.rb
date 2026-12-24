# NameError#receiver and #name of the errors for a missing or a bad name
def t(l)
  r = begin; yield; rescue Exception => e; e; end
  s = r.is_a?(Exception) ? "#{r.class}: #{r.message.lines.first.to_s.chomp} name=#{(r.name.inspect rescue "-")} recv=#{(r.receiver.inspect rescue $!.class)} args=#{(r.args.inspect rescue "-")} key=#{(r.key.inspect rescue "-")}" : r.inspect
  puts "#{l} #{s.gsub(/0x\h+/, "X")[0, 210]}"
end
class A; def inspect = "A!"; private def pv = 1; protected def pt = 1; end
module M; end
o = A.new
t("method") { o.method(:zork) }
t("instance_method") { A.instance_method(:zork) }
t("public_method") { o.public_method(:pv) }
t("public_instance_method") { A.public_instance_method(:pv) }
t("cmethod") { A.method(:zork) }
t("mod im") { M.instance_method(:zork) }
t("alias") { A.class_eval { alias_method :x, :zork } }
t("alias kw") { A.class_eval { alias y zork } }
t("remove") { A.send(:remove_method, :zork) }
t("undef") { A.send(:undef_method, :zork) }
t("undef kw") { A.class_eval { undef zork } }
t("private") { A.send(:private, :zork) }
t("pcm") { A.private_class_method(:zork) }
t("modfn") { M.send(:module_function, :zork) }
t("const") { A.const_get(:Zork) }
t("const2") { A::Zork }
t("const3") { Zork }
t("rm const") { A.send(:remove_const, :Zork) }
t("priv const") { A.private_constant(:Zork) }
t("cvar") { A.class_variable_get(:@@z) }
t("cvar bad") { A.class_variable_get(:z) }
t("cvar kw") { A.class_eval { @@zz } }
t("cvar set") { A.class_variable_set("z", 1) }
t("rm cvar") { A.remove_class_variable(:@@z) }
t("ivar") { o.instance_variable_get("z") }
t("ivar set") { o.instance_variable_set("z", 1) }
t("ivar def") { o.instance_variable_defined?("z") }
t("ivar rm") { o.remove_instance_variable(:@z) }
t("ivar rm2") { o.remove_instance_variable("z") }
t("local") { zork_local }
t("vcall self") { o.instance_eval { zork_v } }
t("nomethod") { o.zork(1, 2) }
t("nil") { nil.zork }
t("private call") { o.pv }
t("protected call") { o.pt }
t("super") { class A2 < A; def zz(*) = super; end; A2.new.zz(3) }
t("attr") { A.send(:attr_accessor, "bad?") }
t("attr2") { A.send(:attr_reader, "1a") }
t("lvget") { binding.local_variable_get(:zork) }
t("struct") { Struct.new(:a).new(1)[:b] }
t("struct kw") { Struct.new("bad") }
t("struct=") { Struct.new(:a).new(1)["b"] = 1 }
t("data") { Data.define(:a).new(b: 1) }
t("frozen") { "a".freeze << "b" }
t("key") { { a: 1 }.fetch(:b) }
t("stop") { [].each.next }
t("respond") { NameError.new("m", :n, receiver: 5) }
t("noreceiver") { raise NameError, "x" }
t("nm args") { NoMethodError.new("m", :n, [1], receiver: 6) }
t("math") { Math.zork }
t("defm") { A.send(:define_method, :q) }
t("refine") { A.send(:public, :zork) }
t("extend") { M.zork }
t("int") { 5.zork }
t("to_proc") { [1].map(&:zork) }
t("sing alias") { class << o; alias q zork; end }
begin
  binding.local_variable_get("1x")
rescue NameError => e
  p e.message.sub(/0x\h+/, ""), e.receiver.class
end
class A; def self.cpriv = 1; private_class_method :cpriv; end
t("pubm class") { A.public_method(:cpriv) }
t("meta im") { A.singleton_class.instance_method(:zork) }
t("meta undef") { class << A; undef_method :zork; end }
t("meta remove") { A.singleton_class.send(:remove_method, :zork) }
