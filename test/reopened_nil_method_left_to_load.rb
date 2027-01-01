# A NilClass method that yields, or that a visibility word closes, and a name nil has no builtin method of.
made = -> { nil.to_i.class }
p made.call
class NilClass
  def to_i = block_given? ? yield : 7
end
p made.call

def go(value) = (value.foo rescue $!.class)
p go(ARGV.empty? ? nil : "s"), go("s")
class NilClass
  def foo = :new
end
class NilClass
  def foo = nil
end

class NilClass
  protected def is_a?(kind) = :new
end
asked = -> { w = ARGV[0]; (w.is_a?(Integer) rescue $!.message) }
p asked.call
