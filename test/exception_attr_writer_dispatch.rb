# An attribute writer of the program's exception class, called on a value
# whose class only the run knows: `$!`, a rescue of several classes, a
# raise of a class held in a variable.
class AppError < StandardError
  attr_accessor :code
  attr_writer :only
  def initialize(m = "dflt", code = 1)
    super(m)
    @code = code
  end
  def seen = @only
end
class Deep < AppError
  attr_accessor :depth
end
class Other < StandardError
  attr_accessor :code
end
class Plain
  attr_accessor :code
end

begin
  raise AppError
rescue AppError, IOError => e
  e.code = 8
  p e.code
  e.code += 2
  p e.code
  x = (e.code = 5)
  p x, e.code
  e.only = :o
  p e.seen
end

begin
  raise AppError
rescue => e
  $!.code = 9
  p e.code
  $!.code += 1
  p e.code
  $!.code ||= 4
  p e.code
  $!.code &&= "set"
  p e.code
  $!.code, y = 6, 7
  p e.code, y
end

# several classes with a writer of the name, a subclass and an object
# that is no exception
[AppError, Deep, Other].each do |k|
  begin
    raise k
  rescue => e
    e.code = k.name
    p e.code
  end
end
[Plain.new, AppError.new, Deep.new].each do |o|
  o.code = 3
  o.code += 1
  p o.code
end

# a class without the writer
[Other, IOError].each do |k|
  begin
    raise k
  rescue => e
    begin
      e.depth = 1
    rescue NoMethodError => n
      puts n.message
    end
  end
end
begin
  raise Deep
rescue AppError, IOError => e
  e.depth = [1]
  e.depth += [2]
  p e.depth, e.code
end

# a private writer, a writer the class defines, and a frozen receiver
class Guarded < StandardError
  attr_accessor :code
  attr_reader :level
  private attr_writer :secret
  def level=(v)
    @level = v * 2
  end
end
[Guarded, Other].each do |k|
  begin
    raise k
  rescue => e
    e&.code = 3
    p e.code
    e.public_send(:code=, 4)
    p e.code
    begin
      e.level = 5
      p e.level
    rescue NoMethodError => n
      puts n.message
    end
    begin
      e.secret = 5
    rescue NoMethodError => n
      puts n.message
    end
    e.freeze
    begin
      e.code = 1
    rescue FrozenError => n
      puts n.class
    end
    p e.code
  end
end
