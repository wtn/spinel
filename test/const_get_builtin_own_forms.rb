# const_get of a builtin's own constant: with inherit off, by a path on Object, on self in a reopened builtin, by a
# nested name, and past a module the class prepends. The program has top-level constants of the same names.
MAX = 7
WNOHANG = 8
Stat = 9
Buffer = 10

p Process.const_get(:WNOHANG, false), File.const_get(:Stat, false), Float.const_get(:MAX, false)
p File.const_get(:SEPARATOR, false), Math.const_get("PI", false)
begin
  File.const_get(:LOCK_EX, false)
rescue NameError => e
  puts e.message
end
begin
  Float.const_get(:Stat, false)
rescue NameError => e
  puts e.message
end

p Object.const_get("Math::PI"), Object.const_get("::Float::MAX"), Object.const_get("File::Stat")
begin
  raise Object.const_get("Errno::ENOENT")
rescue SystemCallError => e
  p e.class
end

class Float
  LIMIT = const_get(:MAX)
  def self.top = const_get(:MAX)
  def self.top_of_self = self.const_get("MAX", false)
  class << self
    def least = const_get(:MIN)
  end
end
p Float::LIMIT, Float.top, Float.top_of_self, Float.least

p IO.const_get(:Buffer), Encoding.const_get(:Converter), Process.const_get(:Tms)
p Thread.const_get(:Mutex), Enumerator.const_get(:Product), ObjectSpace.const_get(:WeakMap)

module Mixed
  PI = :mixed
  EPSILON = :mixed
  EXTRA = :extra
end
class Float
  prepend Mixed
end
p Float.const_get(:EPSILON), Float.const_get(:EXTRA)

# a class of the program: its own constant comes first, a superclass's after what the superclass prepends
class Base
  EXTRA = 1
  prepend Mixed
end
class Sub < Base; end
p Base.const_get(:EXTRA), Base::EXTRA, Sub.const_get(:EXTRA), Sub::EXTRA, Base.const_get(:PI)
