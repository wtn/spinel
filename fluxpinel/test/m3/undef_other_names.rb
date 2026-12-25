# An undef of one name leaves the builtin methods of the other names, and
# the name itself is gone where it was undefined, whichever way the undef
# came about and whenever it runs.
def t(label)
  puts "#{label}: #{yield.inspect}"
rescue NoMethodError, NameError => e
  puts "#{label}: #{e.class} #{e.message[/\A.*?'.*?'/]}"
end

class Plain; end
def builtins(o) = [o.nil?, o == o, o.equal?(o), !o, o.frozen?, "ab".bytesize, [1, 2].first, 3.zero?, nil.to_a]

class Keyword; undef nil?; end
class Call; undef_method :nil?; end
t("other class") { builtins(Plain.new) }
t("undef") { Keyword.new.nil? }
t("undef_method") { Call.new.nil? }
t("other name") { Call.new.frozen? }

# at run time, with the same call before and after
late = Class.new
o = late.new
2.times do |i|
  t("late #{i}") { o.instance_variables }
  late.undef_method(:instance_variables)
rescue NameError => e
  puts e.message[/\A[^#]*/]
end

# a computed name, and several at once
names = %w[itself then].map { |n| "#{n}".to_sym }
multi = Class.new { undef_method(*names, :hash) }
t("computed") { multi.new.itself }
t("string name") { Class.new { undef_method "ta" + "p" }.new.tap { } }
t("last of several") { multi.new.hash }
t("not listed") { multi.new.nil? }

# remove_method and a definition after an undef
again = Class.new { undef_method :itself }
t("gone") { again.new.itself }
again.define_method(:itself) { :own }
t("defined again") { again.new.itself }
again.remove_method(:itself)
t("removed") { again.new.itself.class == again }

# subclasses, singleton classes and class methods
sub = Class.new(Call)
t("subclass") { sub.new.nil? }
sub.define_method(:nil?) { :sub }
t("subclass defines") { sub.new.nil? }
one = Object.new
one.singleton_class.undef_method(:display)
t("singleton") { one.display }
t("other object") { Object.new.respond_to?(:display) }
class Klass; class << self; undef_method :allocate; end; end
t("class method") { Klass.allocate }
t("its subclass") { Class.new(Klass).allocate }
t("other class method") { Plain.allocate.class }

# modules included, extended and prepended after the undef
module Gone; undef_method(:zip) rescue puts($!.class); def enum_for = 1; undef_method :enum_for; end
host = Class.new
h = host.new
t("before include") { h.enum_for.class }
host.include(Gone)
t("after include") { h.enum_for }
ext = Object.new.extend(Gone)
t("extend") { ext.enum_for }
pre = Class.new { prepend Gone; def enum_for = 2 }
t("prepend") { pre.new.enum_for }

# a subclass of a builtin class, and a builtin class itself
class Str < String; undef_method :bytesize; end
class Ary < Array; undef_method :first; end
class Hsh < Hash; undef_method :key?; end
t("String subclass") { Str.new("ab").bytesize }
t("String") { "ab".bytesize }
t("Array subclass") { Ary[1].first }
t("Array") { [1].first }
t("Hash subclass") { Hsh.new.key?(1) }
t("Hash") { { 1 => 2 }.key?(1) }
class Integer; undef_method :pred; end
t("Integer") { 3.pred }
t("Integer other") { 3.succ }
class Comp; include Comparable; def <=>(o) = 0; undef_method :clamp; end
t("Comparable") { Comp.new.clamp(1, 2) }
t("Comparable other") { Comp.new.between?(1, 2) }

# clone, dup, method_missing and respond_to?
t("clone of the class") { Call.clone.new.nil? }
t("dup of the class") { Call.dup.new.nil? }
t("clone of the object") { one.clone.display }
class Miss
  undef_method :nil?, :to_s
  def method_missing(n, *a) = [:missing, n, a]
  def respond_to_missing?(n, _all) = n == :nil?
end
m = Miss.new
t("method_missing") { [m.nil?, m.to_s, m.other(1)] }
t("respond_to?") { [m.respond_to?(:nil?), m.respond_to?(:to_s), m.respond_to?(:hash)] }
t("send") { [m.send(:nil?), m.public_send(:to_s)] }
t("respond_to? plain") { [Call.new.respond_to?(:nil?), Plain.new.respond_to?(:nil?)] }
t("method") { Call.new.method(:nil?) }
t("super") { Class.new(Call) { def nil? = super }.new.nil? }
t("Symbol to_proc") { [Call.new].map(&:nil?) }
t("self call") { Class.new(Call) { def go = nil? }.new.go }
t("many names") do
  c = Class.new { 300.times { |i| define_method("gen_#{i}") { i }; undef_method("gen_#{i}") } }
  [c.new.respond_to?(:gen_299), c.new.nil?, (c.new.gen_150 rescue $!.class)]
end
