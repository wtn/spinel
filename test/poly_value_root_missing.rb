# a method_missing for each object: a boxed `value` with none does not raise past it
class Object
  def method_missing(n, *a) = n == :value ? nil : super
end
class Plain; end
class Holder; attr_reader :value; def initialize(v) = @value = v; end
def pick(a, i) = a[i]
all = [Thread.new { 1 }, 2, [3], "s", 1.5, :s, Object.new, Plain.new, Holder.new(7)]
all.size.times { |i| p pick(all, i).value }
