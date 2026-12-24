# A match in a method leaves $~ of the caller alone, whichever way the method matches
RE = /b(\d)/
module Pat; WORD = /b(\d)/; class Kind; end; end
def check(name) = ("a7" =~ /a(\d)/; yield; puts "#{name} #{$~ && $~[0]} #{$1}")
def m0(s, re) = (re === s)
check("re === s") { m0(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m1(s, re) = (RE === s)
check("RE === s") { m1(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m2(s, re) = (Pat::WORD === s)
check("Pat::WORD === s") { m2(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m3(s, re) = (case s when re then 1 end)
check("case s when re then 1 end") { m3(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m4(s, re) = (case s when String then 1 when RE then 2 end)
check("case s when String then 1 when RE then 2 end") { m4(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m5(s, re) = (case s when Integer, Pat::WORD then 1 end)
check("case s when Integer, Pat::WORD then 1 end") { m5(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m6(s, re) = (case s when *[re] then 1 end)
check("case s when *[re] then 1 end") { m6(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m7(s, re) = (case s; in ^re then 1; end)
check("case s; in ^re then 1; end") { m7(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m8(s, re) = (case s; in RE then 1; end)
check("case s; in RE then 1; end") { m8(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m9(s, re) = (s in ^re)
check("s in ^re") { m9(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m10(s, re) = (s => ^re)
check("s => ^re") { m10(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m11(s, re) = ([s] in [RE])
check("[s] in [RE]") { m11(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m12(s, re) = (s[re] = "y")
check("s[re] = \"y\"") { m12(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m13(s, re) = (s[re] ||= "y")
check("s[re] ||= \"y\"") { m13(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m14(s, re) = (s[re] &&= "y")
check("s[re] &&= \"y\"") { m14(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m15(s, re) = (s[re] += "y")
check("s[re] += \"y\"") { m15(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m16(s, re) = (s[re], k = "y", 1)
check("s[re], k = \"y\", 1") { m16(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m17(s, re) = ([s].any?(re))
check("[s].any?(re)") { m17(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m18(s, re) = ([s].all?(re))
check("[s].all?(re)") { m18(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m19(s, re) = ([s].none?(re))
check("[s].none?(re)") { m19(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m20(s, re) = ([s].one?(re))
check("[s].one?(re)") { m20(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m21(s, re) = (s.send(:=~, re))
check("s.send(:=~, re)") { m21(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m22(s, re) = (s.public_send(:[], re))
check("s.public_send(:[], re)") { m22(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m23(s, re) = (z = :match; s.send(z, re))
check("z = :match; s.send(z, re)") { m23(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m24(s, re) = ([s, re].inject(:=~))
check("[s, re].inject(:=~)") { m24(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m25(s, re) = ([s, re].reduce(:index))
check("[s, re].reduce(:index)") { m25(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m26(s, re) = (s.then(&re.method(:match)))
check("s.then(&re.method(:match))") { m26(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m27(s, re) = (s.method(:[]).call(re))
check("s.method(:[]).call(re)") { m27(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m28(s, re) = (eval(%q(s =~ re)))
check("eval(%q(s =~ re))") { m28(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m29(s, re) = (s.instance_eval(%q(self =~ RE)))
check("s.instance_eval(%q(self =~ RE))") { m29(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m30(s, re) = ([s].slice_before(re).to_a)
check("[s].slice_before(re).to_a") { m30(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m31(s, re) = ([s].slice_after(re).to_a)
check("[s].slice_after(re).to_a") { m31(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m32(s, re) = ([s].find { |x| re === x })
check("[s].find { |x| re === x }") { m32(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m33(s, re) = (yield; s[re])
check("yield; s[re]") { m33(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m34(s, re) = (s[re]; yield)
check("s[re]; yield") { m34(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m35(s, re) = (s.index(re); yield)
check("s.index(re); yield") { m35(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m36(s, re) = (yield; re === s)
check("yield; re === s") { m36(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
def m37(s, re) = (s.start_with?(%q(x), re); yield)
check("s.start_with?(%q(x), re); yield") { m37(+%q(ab2c), RE) { "q5" =~ /q(\d)/ } }
# the block of the caller sets $~ of the caller, between two matches of the method
def twice(s, re, &b) = (b.call(1); s[re]; b.call(2); $~ && $~[0])
"a7" =~ /a(\d)/
p twice("ab2c", RE) { |i| p $~[0]; "q#{i}" =~ /q(\d)/ }, $~[0]
def kinds(x) = (case x when Integer then :i when String, Pat::Kind then :s end)
"a7" =~ /a(\d)/
p kinds(1), kinds("b2"), $~[0]
# a Regexp that comes from elsewhere than a parameter, and a name that is known at the call
class Held
  def initialize(re) = (@re = re; @h = { k: re })
  def at(s) = s[@re]
  def put(s) = (s[@h[:k]] = "z")
  def deep(s) = [s].map { |x| x[@h.fetch(:k)] }
  def sent(s, how) = s.send(how, @re)
  def later(s) = -> { s[@re] }
  def many(s, n) = n.zero? ? s[@re] : [many(s, n - 1), s.index(@re)]
  def out(s) = (yield s[@re]; s.index(@re))
  def fail(s) = (s[@re, 1, 2, 3] rescue 0)
  define_method(:dm) { |s| s.dup.then { |x| x[@re] } }
end
h = Held.new(RE)
check("at") { p h.at("ab2c") }
check("put") { h.put(+"ab2c") }
check("deep") { p h.deep("ab2c") }
[:=~, "match", :index, :[], :length].each { |how| check("sent #{how}") { (h.sent("ab2c", how) rescue 0) } }
check("later") { p h.later("ab2c").call }
check("many") { p h.many("ab2c", 2) }
check("out") { h.out("ab2c") { |x| p x, $~[0]; "q5" =~ /q(\d)/ } }
check("fail") { h.fail("ab2c") }
check("throw") { catch(:t) { h.out("ab2c") { throw :t } } }
check("raise") { h.out("ab2c") { raise "x" } rescue 0 }
# slice_before and slice_after match in the frame that runs their Enumerator
"a7" =~ /a(\d)/
p ["ab2c"].slice_before(RE).to_a, $~[0]
"a7" =~ /a(\d)/
p ["ab2c"].slice_after(RE).to_a, $~[0]
