# Regexp::TimeoutError is a RegexpError with a name, a superclass and subclasses.
class SlowMatch < Regexp::TimeoutError
  attr_reader :pattern
  def initialize(message = "slow", pattern: nil)
    super(message)
    @pattern = pattern
  end
end

def caught
  yield
rescue RegexpError => e
  p [e.class, e.message]
end

p Regexp::TimeoutError, Regexp::TimeoutError.name, Regexp::TimeoutError.superclass
p Regexp::TimeoutError.ancestors.take(4), SlowMatch.ancestors.take(3)
p Regexp.const_get(:TimeoutError), defined?(Regexp::TimeoutError)
p Regexp::TimeoutError.new, Regexp::TimeoutError.new("m"), Regexp::TimeoutError < IOError
caught { raise Regexp::TimeoutError }
caught { raise Regexp::TimeoutError, "limit" }
caught { raise SlowMatch }
begin
  raise SlowMatch.new("sub", pattern: /a/)
rescue Regexp::TimeoutError => e
  p e, e.pattern
end
begin
  raise RegexpError, "syntax"
rescue Regexp::TimeoutError
  p 1
rescue RegexpError
  p 2
end
begin
  raise Regexp::TimeoutError, "x"
rescue IO::TimeoutError
  p 3
rescue => e
  p e.is_a?(RegexpError)
end
