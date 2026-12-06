# A block handed on to `klass.new(&block)`, where klass is a class held as a
# value, is kept by the object's initialize and run later: its writes to a
# local of the program reach that local, as they do for `BV.new { ... }`.
class BV
  def initialize(opts = nil, &block) = @block = block
  def go = @block.call
end
class BW < BV; end

hits = 0
def mk(klass, &block) = klass.new(&block)
v = mk(BV) { hits += 1 }
w = mk(BW) { hits += 10 }
v.go
v.go
w.go
p hits

class Registry
  def self.all = (@all ||= [])

  def self.add(*classes, &block)
    classes.each { |klass| all << klass.new({}, &block) }
  end

  def self.each_entry_of(*names, &block)
    add BV, &block
  end
end

count = 0
log = []
Registry.each_entry_of(:title, :content) { count += 1; log << count }
Registry.all.each(&:go)
Registry.all.each(&:go)
p count, log
