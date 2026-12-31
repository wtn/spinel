# Hash.allocate, and the values that default_proc= takes.
class Sub < Hash; end
def try(name)
  p [name, yield]
rescue ArgumentError, TypeError, FrozenError => e
  p [name, e.class, e.message]
end

try(:allocate) { h = Hash.allocate; h[:a] = 1; [h, h.class, h.default, h.default_proc, h[:b]] }
try(:allocate_new) { Hash.allocate.equal?(Hash.allocate) }
try(:allocate_send) { [Hash.send(:allocate), Hash.method(:allocate).call, Class.instance_method(:allocate).bind_call(Hash)] }
try(:allocate_sub) { [Sub.allocate.class, Class.new(Hash).allocate] }
try(:allocate_argument) { Hash.allocate(1) }

def two(h, k) = [h.class, k]
def one(h) = h
def rest(*a) = a.size
class Twice; def to_proc = proc { |h, k| k.to_s * 2 }; end
class One; def to_proc = ->(a) { a }; end
class Hidden
  private def to_proc = proc { |h, k| h[k] = :hidden }
end
class Missing
  def method_missing(name, *) = name == :to_proc ? proc { |h, k| [:missing, k] } : super
  def respond_to_missing?(name, all = false) = name == :to_proc
end
class Five; def to_proc = 5; end
class None; def to_proc = nil; end
class Raises; def to_proc = raise(ArgumentError, "no proc"); end
class Undefined < Hash; undef_method :to_proc; end
class Denies < Hash; def respond_to?(name, all = false) = false; end
class Again; def to_proc = Twice.new; end
class Name; def to_proc = :key?; end
class Table; def to_proc = { a: 1 }; end

def set(value, h = {})
  h.default_proc = value
  h[:q]
end
try(:method) { set(method(:two)) }
try(:method_sub) { set(method(:two), Sub.new) }
try(:method_kind) { h = {}; h.default_proc = method(:two); [h.default_proc.class, h.default_proc.lambda?] }
try(:method_one) { set(method(:one)) }
try(:method_rest) { set(method(:rest)) }
try(:method_builtin) { set(5.method(:+)) }
try(:symbol) { set(:key?) }
try(:hash) { set({ a: 1 }) }
try(:to_proc) { set(Twice.new) }
try(:to_proc_one) { set(One.new) }
try(:private) { set(Hidden.new) }
try(:missing) { set(Missing.new) }
try(:five) { set(Five.new) }
try(:none) { set(None.new) }
try(:raises) { set(Raises.new) }
try(:undefined) { set(Undefined.new) }
try(:denies) { set(Denies.new) }
try(:again) { set(Again.new) }
try(:name) { set(Name.new) }
try(:table) { set(Table.new) }
try(:integer) { set(5) }
try(:false) { set(false) }
try(:unbound) { set(method(:two).unbind) }
try(:nil) { set(nil, Hash.new(3)) }
try(:value) { h = {}; (h.default_proc = Twice.new).class }
try(:send) { h = {}; [h.send(:default_proc=, Twice.new).class, h[:ab]] }
try(:same) { b = proc { 1 }; h = {}; h.default_proc = b; h.default_proc.equal?(b) }

# a value that raises leaves the default as it is
h = Hash.new(3)
[5, Five.new, Raises.new, method(:one)].each { |v| try(:kept) { h.default_proc = v } }
p h[:q]

# a frozen Hash
try(:frozen) { {}.freeze.default_proc = 5 }

# a Symbol, a Method and a Proc as the block of new
try(:new_symbol) { h = Hash.new(&:key?); [h[:q], h.default_proc.lambda?, h.default_proc.arity] }
try(:new_fetch) { Hash.new(&:key).tap { |x| x[:a] = :q }[:q] }
try(:new_method) { Hash.new(&method(:two))[:q] }
def made(&block) = Class.new(Hash).new(&block)
try(:class_new) { made { |x, k| [x.size, k] }[:q] }
try(:class_new_symbol) { made(&:key?)[:q] }
try(:class_new_method) { made(&method(:rest))[:q] }
try(:class_new_one) { made(&->(a) { a }) }
