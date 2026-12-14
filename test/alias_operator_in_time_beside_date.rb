require "date"

class Duration
  def initialize(seconds) = @seconds = seconds
  def since(time) = time.to_i + @seconds
  def until(time) = time.to_i - @seconds
end

class Date
  def plus_with_duration(other)
    other.is_a?(Duration) ? other.since(self.to_time) : plus_without_duration(other)
  end
  alias_method :plus_without_duration, :+
  alias_method :+, :plus_with_duration
end

class Time
  def plus_with_duration(other)
    if Duration === other
      other.since(self)
    else
      plus_without_duration(other)
    end
  end
  alias_method :plus_without_duration, :+
  alias_method :+, :plus_with_duration

  def minus_with_duration(other)
    if Duration === other
      other.until(self)
    else
      minus_without_duration(other)
    end
  end
  alias_method :minus_without_duration, :-
  alias_method :-, :minus_with_duration

  def compare_with_coercion(other)
    other.is_a?(Time) ? compare_without_coercion(other) : nil
  end
  alias_method :compare_without_coercion, :<=>
  alias_method :<=>, :compare_with_coercion
end

t = Time.at(100).utc
p((t + 5).to_i)
p t + Duration.new(3)
p((t - 5).to_i)
p t - Duration.new(3)
p t <=> Time.at(50)
p t <=> 5
p (Date.new(2020, 1, 10) + 5).to_s
