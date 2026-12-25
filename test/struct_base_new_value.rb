# K.new(:a) where K < Struct makes a Struct class below K wherever it is written
class Opts < Struct
  def hi = "hi #{z}"
  def self.make(v) = new(v)
end
class Deep < Opts; end
module M; end

x = Opts.new(:z)
o = x.new(5)
p o.z, o.hi, x.make(7).hi, x.superclass, x.members, o.is_a?(Opts), o == x.new(5)

def mk = Opts.new(:z, :w)
k = mk
p k.new(1, 2).w, k.new(1, 2).hi, k.superclass, k.members

b = Opts.new(:z) { def yo = "yo #{z} #{hi}" }
p b.new(1).yo
kw = Opts.new(:z, :w, keyword_init: true)
p kw.new(z: 1, w: 2).hi
p Opts.new(:z).new(3).hi
[Opts.new(:z), Opts.new(:z, :w)].each { |c| p c.members }
d = Deep.new(:z)
p d.new(4).hi, d.superclass, d.superclass.superclass

class Holder
  def initialize = @k = Opts.new(:z)
  def go = @k.new(8).hi
end
p Holder.new.go
M::R = Opts.new(:z)
p M::R.new(1).hi, M::R.superclass
w = nil
w ||= Opts.new(:z)
p w.new(6).hi
m, n = Opts.new(:z), Opts.new(:z, :y)
p m.new(4).hi, n.members
LIST = %i[a b]
l = Opts.new(*LIST)
p l.new(1, 2).b
def unread(*names) = Opts.new(*names)   # not called: its names are the run time's
