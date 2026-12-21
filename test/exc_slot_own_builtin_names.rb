# A program whose exception class redefines a method the runtime has for
# exceptions still reaches it through a slot that also holds a builtin one.
class AppError < StandardError
  def to_s
    "own to_s"
  end

  def cause
    "own cause"
  end

  def is_a?(k)
    k == String || super
  end

  def respond_to?(name, all = false)
    name == :zork || super
  end

  def equal?(o)
    true
  end

  def nil?
    true
  end

  def display
    puts "own display"
  end

  def tap
    6
  end

  def method_missing(name, *args)
    "missing #{name} #{args}"
  end

  def respond_to_missing?(name, all = false)
    true
  end
end

class Holder
  attr_accessor :err
  def initialize
    @err = nil
  end
end

def show(e)
  puts e.to_s, "#{e}"
  p e.cause, e.is_a?(String), e.respond_to?(:zork), e.equal?(1), e.nil?
  e.display
  puts
  p e.tap { }.class
  begin
    p e.zork(1)
  rescue NoMethodError => x
    puts x.message
  end
end

show(AppError.new("a"))
begin
  raise IOError, "io"
rescue => e
  show(e)
end

h = Holder.new
p h.err
h.err = AppError.new("b")
show(h.err)
begin
  raise IOError, "io"
rescue => e
  h.err = e
end
show(h.err)
