# `new` on a builtin class held as a value keeps the builtin's where the call
# runs ahead of the program's `new`.
def f(k) = k.new("m")

p f(ArgumentError).class
class ArgumentError
  def self.new(a = 1) = [:own, a]
end

k = [Time, String][ARGV.size]
p k.new(2001).year
Time.define_singleton_method(:new) { |*a| a.size }
