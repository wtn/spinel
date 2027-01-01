# p and a container's inspect call #inspect on an object below BasicObject: one with none raises NoMethodError, or its
# method_missing is called
class Blank < BasicObject
  def initialize = @a = 1
end
class Below < Blank; end
class Own < BasicObject
  def inspect = "own"
end
class Proxy < BasicObject
  def initialize(target) = @target = target
  def method_missing(name, *args, &block) = @target.__send__(name, *args, &block)
  def respond_to_missing?(name, all = false) = false
end
class BelowProxy < Proxy; end
class Passes < BasicObject
  def method_missing(name, *args) = super
end
class Counts < BasicObject
  def method_missing(name, *args)
    @n = (@n || 0) + 1
    "#{name} #{args.size} #{@n}"
  end
end
class Sym < BasicObject
  def method_missing(name, *args) = name
end
Pair = Struct.new(:a, :b)
Holder = Data.define(:v)
class Plain
  def initialize(v) = @v = v
end

def try(label)
  print label, ": "
  yield
rescue NoMethodError => e
  puts "#{e.class}: #{e.message}"
end

try("p") { p Blank.new }
try("subclass") { p Below.new }
try("second argument") { p 1, Blank.new }
try("Array") { p [1, Blank.new] }
try("nested Array") { puts [[Blank.new]].to_s }
try("Hash") { p({ a: Blank.new }) }
try("Struct") { p Pair.new(1, Blank.new) }
try("Data") { p Holder.new(v: Blank.new) }
try("ivar") { p Plain.new(Blank.new) }
try("boxed") { [3, Blank.new].each { |o| p o } }
try("format") { puts "%p" % [Blank.new] }
try("bare") { p BasicObject.new }
try("bare in an Array") { p [BasicObject.new] }
try("super") { p Passes.new }
try("super in an Array") { p [Passes.new] }

try("own") { p Own.new, [Own.new] }
try("proxy") { p Proxy.new([1, "s"]), [Proxy.new(nil), BelowProxy.new(:b)] }
try("proxy in a Struct") { p Pair.new(Proxy.new(2), 3) }
try("no String") { p Sym.new }
try("count") do
  c = Counts.new
  p c, [c]
  p c
end
