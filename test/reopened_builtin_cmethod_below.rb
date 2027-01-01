# A class method of a reopened builtin class answers on the builtin classes below it, with the class called as self.
class IO
  def self.rd = self
  def self.sum(a, b = 2, *c, k: 3) = [name, a, b, c, k, block_given? && yield(a)]
  class << self
    def tag = "<#{name}>"
  end
end

p File.rd, IO.rd, File.tag, IO.tag
p File.sum(1), File.sum(1, 5, 6, k: 7) { |x| x + 1 }
p File.respond_to?(:rd), File.send(:rd), File.method(:rd).call, [File, IO].map { |k| k.rd }

class File
  def self.go = rd
end
p File.go

class Numeric
  def self.parse(s) = [self, s.to_i]
end
p Integer.parse("12"), Float.parse("3"), Rational.parse("4")

# the nearest class that has the method answers
class Exception
  def self.code = :exception
end
class StandardError
  def self.code = @code ||= name.size
end
class KeyError
  def self.code = :key
end
class Missing < ArgumentError; end
p KeyError.code, ArgumentError.code, Missing.code, NoMemoryError.code, StandardError.code
begin
  raise Missing
rescue ArgumentError => e
  p e.class.code
end

class SystemCallError
  def self.number = self::Errno
end
p Errno::ENOENT.number

# a second reopening replaces the method below as well
class IO
  def self.rd = :again
end
p File.rd, IO.rd

# Object's, on a builtin held as a value and on a subclass of one
class Object
  def self.label = "label of #{name}"
end
class Words < Array; end
p [String, Hash].map { |k| k.label }, Words.label, String.label

# a method the class below has already, and one the reopened class loses or gets in another way
def Array.size_of = :own
class Object
  def self.size_of = [:object, self]
end
def File.kind = :file
class IO
  def self.kind = [:io, self]
  def self.gone = 1
end
class << IO
  undef gone
end
p Array.size_of, File.kind, IO.kind, (File.gone rescue $!.class)
