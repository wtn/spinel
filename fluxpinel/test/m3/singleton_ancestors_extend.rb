# Repeated extend and prepend deduplication, singleton_class.ancestors,
# singleton_class.prepend, and super across the singleton ancestor chain.

module A
  def inherited(b)
    puts "A"
    super
  end
end

module B
  def inherited(b)
    puts "B"
    super
  end
end

class C
  extend A
  extend B
  extend A
end

class S < C; end
p C.singleton_class.ancestors.take(5)
p S.singleton_class.ancestors.take(6)

# repeated extend across a superclass chain
class Base
  extend A
end

class Mid < Base
  extend B
  extend A
end

class Sub < Mid; end
p Mid.singleton_class.ancestors.take(5)
p Sub.singleton_class.ancestors.take(6)

# repeated prepend on a class and include/prepend interaction
module PA
  def f = ["PA", *super]
end

module PB
  def f = ["PB", *super]
end

class PBase
  def f = ["PBase"]
end

class P1 < PBase
  prepend PA
  prepend PB
  prepend PA
end
p P1.new.f
p P1.ancestors.take(4)

class P2
  include PA
  prepend PA
end

class P3
  prepend PA
  include PA
end

class P4Base
  include PA
end

class P4Sub < P4Base
  prepend PA
end
p P2.ancestors.take(4)
p P3.ancestors.take(4)
p P4Sub.ancestors.take(5)

# singleton_class.prepend, extend, class << self, and super order
module SP
  def call_chain = ["SP", *super]
end

module SE
  def call_chain = ["SE"]
end

class Full
  extend SE
  singleton_class.prepend SP
  singleton_class.prepend SP

  def self.call_chain = ["Full", *super]
end
p Full.call_chain
p Full.singleton_class.ancestors.take(5)
p Full.respond_to?(:call_chain), Full.singleton_class.method_defined?(:call_chain)
p Full.singleton_class.include?(SE), Full.singleton_class.include?(SP)
p Full.singleton_class < SE, Full.singleton_class < SP
p Full.is_a?(SE), Full.is_a?(SP)

# hooks for extend, singleton_class.include, and singleton_class.prepend
$hook_log = []

module H1
  def self.included(base) = ($hook_log << [:inc1, base])
  def self.prepended(base) = ($hook_log << [:prep1, base])
  def self.extended(base) = ($hook_log << [:ext1, base])
end

module H2
  def self.included(base) = ($hook_log << [:inc2, base])
end

class Hooked
  extend H1
  extend H1
  class << self
    include H2
    prepend H1
  end
end
p $hook_log
p Hooked.singleton_class.ancestors.take(5)

# multi-argument extend and module extend self
module ME1
  def g = ["ME1", *super]
end

module ME2
  def g = ["ME2"]
end

class MultiExt
  extend ME1, ME2
end
p MultiExt.g
p MultiExt.singleton_class.ancestors.take(4)

module SelfExt
  extend self
  extend self
  def hi = :hi
end
p SelfExt.hi
p SelfExt.singleton_class.ancestors.take(3)

# methods, singleton_methods, and singleton_class.instance_methods(false)
module MM
  def from_m = 1
end

module MP
  def from_p = 2
end

class MBase
  def self.from_base = 3
end

class MChild < MBase
  def self.from_child = 4
  extend MM
  singleton_class.prepend MP
end
p MChild.methods(false).sort
p MChild.singleton_methods(false).sort
p MChild.singleton_methods(true).sort
p MChild.singleton_class.instance_methods(false).sort

# builtin singleton class ancestors
p Object.singleton_class.ancestors
p BasicObject.singleton_class.ancestors
p Class.singleton_class.ancestors
p Module.singleton_class.ancestors

# regular object singleton_class.prepend deduplication
module OA
  def run = ["OA", *super]
end

module OB
  def run = ["OB", *super]
end

class ObjBase
  def run = ["ObjBase"]
end

o = ObjBase.new
o.singleton_class.prepend OA
o.singleton_class.prepend OB
o.singleton_class.prepend OA
p o.run

# nested shared prepends and diamond prepend DAG deduplication
module PX; end
module PNA; prepend PX; end
module PNB; prepend PX; end
class PNC; prepend PNA; prepend PNB; end
class PNI; include PNA; include PNB; end
class PNIP; include PX; prepend PNA; end
p PNC.ancestors.take(5)
p PNI.ancestors.take(5)
p PNIP.ancestors.take(5)

dag_layers = [Module.new]
20.times do
  prev = dag_layers.last
  m1 = Module.new { prepend prev }
  m2 = Module.new { prepend prev }
  top = Module.new { prepend m1; prepend m2 }
  dag_layers << top
end
p dag_layers.last.ancestors.uniq.length

# super across a module both included and prepended
module BothM
  def f
    [:m, defined?(super), *(defined?(super) ? super : [])]
  end
  alias f_alias f
end
class BothBase
  def f = [:base]
end
class BothSub < BothBase
  include BothM
  prepend BothM
  def f = [:sub, *super]
end
class BothNoBase
  include BothM
  prepend BothM
  def f = [:nobase, *super]
end
p BothSub.new.f
p BothSub.new.send(:f)
p BothSub.new.method(:f).call
p BothSub.new.f_alias
p BothNoBase.new.f

module BothSM
  def sf = [:sm, *(defined?(super) ? super : [])]
end
class BothSBase
  def self.sf = [:sbase]
end
class BothSSub < BothSBase
  extend BothSM
  singleton_class.prepend BothSM
  def self.sf = [:ssub, *super]
end
p BothSSub.sf

module BothDM
  define_method(:g) { [:dm, *super()] }
end
class BothDBase
  def g = [:dbase]
end
class BothDSub < BothDBase
  include BothDM
  prepend BothDM
  def g = [:dsub, *super]
end
p BothDSub.new.g

module BothBlkM
  def h = [1].map { [:bm, *super] }.first
end
class BothBlkBase
  def h = [:bbase]
end
class BothBlkSub < BothBlkBase
  include BothBlkM
  prepend BothBlkM
  def h = [:bsub, *super]
end
p BothBlkSub.new.h

# earlier visibility and undef entries hide later definitions in listings
module VisP
  private
  def vf = :p
  protected
  def vg = :pg
end
class VisC
  def self.vf = :c
  def self.vg = :cg
  singleton_class.prepend VisP
end
vsc = VisC.singleton_class
p [VisC.public_methods.include?(:vf), VisC.public_methods.include?(:vg)]
p [VisC.protected_methods.include?(:vf), VisC.protected_methods.include?(:vg)]
p [VisC.private_methods.include?(:vf), VisC.private_methods.include?(:vg)]
p [VisC.methods.include?(:vf), VisC.methods.include?(:vg)]
p [VisC.public_methods(false).include?(:vf), VisC.private_methods(false).include?(:vf)]
p [vsc.public_instance_methods.include?(:vf), vsc.public_instance_methods.include?(:vg)]
p [vsc.protected_instance_methods.include?(:vf), vsc.protected_instance_methods.include?(:vg)]
p [vsc.private_instance_methods.include?(:vf), vsc.private_instance_methods.include?(:vg)]
p [vsc.instance_methods.include?(:vf), vsc.instance_methods.include?(:vg)]
p [vsc.public_instance_methods(false).include?(:vf), VisC.singleton_methods.include?(:vf)]

class VisInst
  def vf = :i
  prepend VisP
end
p [VisInst.public_instance_methods.include?(:vf), VisInst.private_instance_methods.include?(:vf), VisInst.instance_methods.include?(:vf)]

class UndefBase
  def self.ub = 1
  def ui = 2
end
class UndefSub < UndefBase
  class << self
    undef_method :ub
  end
  undef_method :ui
end
p [UndefSub.public_methods.include?(:ub), UndefSub.instance_methods.include?(:ui)]

# unrelated inherited extend preserves Method#owner for Kernel private methods
module EmptyExt; end
module PutsExt
  def puts = :custom
end
class OwnerBase; end
class OwnerSub < OwnerBase; end
m_puts = OwnerSub.method(:puts)
p [m_puts.owner, OwnerSub.method(:puts).owner]
OwnerBase.extend(EmptyExt)
p [m_puts.owner, OwnerSub.method(:puts).owner]
OwnerSub.extend(EmptyExt)
p [m_puts.owner, OwnerSub.method(:puts).owner]
OwnerBase.extend(Enumerable)
p [m_puts.owner, OwnerSub.method(:puts).owner]
OwnerBase.extend(PutsExt)
p [m_puts.owner, OwnerSub.method(:puts).owner]
p o.singleton_class.ancestors.take(4).map { |x| x.singleton_class? ? :sc : x }

# Method#owner of a builtin module's method found through an extend
class CmpBase; end
class CmpSub < CmpBase; end
CmpBase.extend(Comparable)
p [CmpBase.method(:clamp).owner, CmpSub.method(:clamp).owner, CmpBase.public_method(:between?).owner]
class EnumExt; end
EnumExt.extend(Enumerable)
p [EnumExt.method(:map).owner, EnumExt.method(:map).unbind.owner, EnumExt.respond_to?(:each_slice)]
