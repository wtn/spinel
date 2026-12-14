# private, public, protected and module_function with no names inside a method warn, as CRuby does
require "stringio"
$stderr = $io = StringIO.new
def show(label)
  $io.truncate(0)
  $io.rewind
  yield
  puts "#{label}: #{$io.string.gsub(__dir__ + "/", "").inspect}"
end

class A
  def self.mk = private
  def self.pub = public
  def self.prot = protected
  def self.sm = send(:private)
  def self.usm = __send__(:public)
  def self.mf = module_function
  def self.withargs = private(:to_s)
  def self.nested = [1].each { private }
  def self.twice = (private; public)
end
module M
  def self.mf = module_function
end

show("private") { A.class_eval { mk } }
show("public") { A.class_eval { pub } }
show("protected") { A.class_eval { prot } }
show("send") { A.class_eval { sm } }
show("__send__") { A.class_eval { usm } }
show("module_function") { M.mf }
show("with names") { A.class_eval { withargs } }
show("in a block of the method") { A.class_eval { nested } }
show("twice") { A.class_eval { twice } }
show("class body") { class A; private; public; protected; end }
show("explicit receiver") { A.send(:private) }

$VERBOSE = false
show("verbose false") { A.class_eval { mk } }
$VERBOSE = nil
show("verbose nil") { A.class_eval { mk } }
$VERBOSE = true
show("verbose true") { A.class_eval { mk; mk } }
$VERBOSE = false

module Warning
  def self.warn(msg, **kw) = print("hook: ", msg.gsub(__dir__ + "/", ""))
end
A.class_eval { mk }
