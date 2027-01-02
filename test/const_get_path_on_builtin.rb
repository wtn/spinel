# const_get with a path on a builtin other than Object, and on self in a block of a reopened builtin
MAX = 7

p Comparable.const_get("Math::PI"), String.const_get("Process::WNOHANG"), Float.const_get("::File::SEPARATOR")
p Object.const_get("Math::PI", false), Kernel.const_get("Float::DIG")
p String.const_get("Thread::Queue").new.class
begin
  Math.const_get("Float::NOPE")
rescue NameError => e
  p e.class
end

class Float
  def self.tops = [1, 2].map { const_get(:MAX) }
  def self.least = [1].each { |x| return self.const_get(:MIN) }
  TEXTS = %w[DIG EPSILON].size.times.map { |i| const_get(:DIG) + i }
  def self.later = lambda { const_get(:MANT_DIG) }
  def self.deep = [1].map { [2].map { const_get(:DIG) } }
end
p Float.tops, Float.least, Float::TEXTS, Float.later.call, Float.deep

module Process
  def self.flags = [1].map { const_get(:WNOHANG, false) }
end
p Process.flags

# a module the class includes does not hide the class's own constant
module Mixed
  EXTENDED = :mixed
end
class Regexp
  include Mixed
  FLAGS = [1].map { const_get(:EXTENDED) }
end
p Regexp::FLAGS, Comparable.const_get("Regexp::EXTENDED")
