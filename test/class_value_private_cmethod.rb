# A private or protected class method called on a class a parameter holds:
# `private` in `class << self`, an extended module's, private_class_method.
module Ext
  def ext_pub = 1
  private def ext_priv = 2
  protected def ext_prot = 3
end

class Base
  extend Ext
  class << self
    def pub = 4
    def own = priv + self.priv + pcm
    def peer(o) = o.prot
    private
    def priv = 5
    def args(a, k: 0) = a + k
    protected
    def prot = 6
  end
  def self.pcm = 7
  private_class_method :pcm
end

class Sub < Base
  public_class_method :pcm
  class << self
    public :priv
    private :pub
  end
end

module Mod
  def self.mod_priv = 8
  private_class_method :mod_priv
end

def t
  yield
rescue NameError => e
  "#{e.class}: #{e.message}"
end

def plain(o)
  puts t { o.pub }, t { o.priv }, t { o.prot }, t { o.pcm }
  puts t { o.ext_pub }, t { o.ext_priv }, t { o.ext_prot }
end

def literal(o)
  puts t { o.public_send(:pub) }, t { o.public_send(:priv) }, t { o.public_send(:prot) }, t { o.public_send(:pcm) }
  puts t { o.public_send(:ext_pub) }, t { o.public_send(:ext_priv) }, t { o.public_send(:ext_prot) }
end

def named(o, m) = t { o.public_send(m) }
def sent(o, m) = o.send(m)
def splat(o, *a, **k) = t { o.public_send(:args, *a, **k) }
def answers(o, m) = [o.respond_to?(m), o.respond_to?(m, true)]
def mod(o) = t { o.mod_priv }

[Base, Sub].each do |k|
  puts k
  plain(k)
  literal(k)
  %i[pub priv prot pcm ext_pub ext_priv ext_prot].each do |m|
    puts "#{m} #{named(k, m)} #{sent(k, m)} #{answers(k, m)}"
  end
  puts splat(k, 1, k: 2)
  puts k.own, Base.peer(k)
end
puts mod(Mod)

# the receiver and the arguments of the refusal
def refused(o)
  o.args(1)
rescue NoMethodError => e
  p e.receiver, e.name, e.args
end
refused(Base)

# a capture called at once
def cap_priv(o) = (o.public_method(:priv).call rescue "#{$!.class}: #{$!.message}")
def cap_prot(o) = (o.public_method(:prot).call rescue "#{$!.class}: #{$!.message}")
def cap_pub(o) = o.public_method(:ext_pub).call
def cap_any(o) = o.method(:priv).call
puts cap_priv(Base), cap_priv(Sub), cap_prot(Base), cap_pub(Sub), cap_any(Base)

# a value that is a class or an instance
class Inst
  def pub = 10
  def priv = 11
  private def pcm = 12
end
def either(o) = [t { o.pub }, t { o.priv }, t { o.public_send(:pcm) }]
puts either(Base), either(Sub), either(Inst.new)

# a word counts from where its body runs: one after the call, in a subclass
class Early
  def self.word = 13
end
class EarlySub < Early; end
def early(o) = o.word
p early(Early), early(EarlySub)
class EarlySub
  private_class_method :word
end
p t { early(Early) }, t { EarlySub.word }

# a word that repeats what the class inherits makes no entry: a later one of the parent's reaches it
class Top
  def self.again = 14
  def self.redone = 15
  def self.kept = 16
  private_class_method :again, :redone
end
class Repeats < Top
  private_class_method :again, :redone, :kept
end
class Top
  public_class_method :again
  def self.redone = 17
  public_class_method :kept
end
def again(o) = o.again
def redone(o) = o.redone
def kept(o) = o.kept
p t { again(Repeats) }, t { redone(Repeats) }, t { kept(Repeats) }, t { kept(Top) }

# an undef below a private one
module Hid
  private def hid = 18
end
class Shows
  extend Hid
end
class Undoes < Shows
  class << self
    undef_method :hid
  end
end
def hid(o) = o.hid
puts t { hid(Shows) }, t { hid(Undoes) }

# a subclass's own public word, with a later def of the parent's
class Early; class << self; def x(a = 0) = [:early, a]; private :x; end; end
class Opened < Early; class << self; public :x; end; end
def captured(k) = k.public_method(:x).call
p((captured(Opened) rescue $!.message))
class Early; def self.x(a = 0) = [:late, a]; end

# classes no call reaches, beside one whose own def is private
class Open; def self.y = 1; class << self; public :y; end; end
class Shut < Open; class << self; private; def y = 2; end; end
def ask_y(k) = k.y
p((ask_y(Shut) rescue $!.message))
class Other; def self.y = 1; class << self; private :y; end; end
class Wide < Other; public_class_method :y; end
