# A copy of a class that runs out of stack is not listed among the subclasses
class Base
  def hi = :hi
end

class Mid < Base
  @label = :mid
  class << self
    attr_reader :label
  end
  30.times { |i| include Module.new { define_method(:"m#{i}") { i } } }
end

def copies = (Mid.dup; copies)
def classes = (Class.new(Base); classes)

def overflow
  Fiber.new do
    yield
  rescue SystemStackError
    :overflow
  end.resume
end

p overflow { copies }
subs = Base.subclasses
p subs.size > 1
p subs.map { |c| c.new.hi }.uniq
p subs.map { |c| [c.new.m0, c.new.m29, c.label] }.uniq
p overflow { classes }
p Base.subclasses.map { |c| c.name || c.inspect[0, 8] }.uniq

class Seen < Base
  def self.method_added(name)
    puts "#{name} #{Base.subclasses.include?(self)}"
  end
  def one = 1
end
Seen.dup
p Base.subclasses.first.new.one

class Seen
  def self.method_added(name) = raise("no #{name}")
end
before = Base.subclasses.size
begin
  Seen.dup
rescue RuntimeError => e
  p e.message, Base.subclasses.size - before
end
