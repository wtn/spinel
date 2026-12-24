# Comparable's operators for a Time the program gives its own `<=>`, loaded
# only then: the builtin ones compare the instants.
class Time
  def ==(other)
    return true if equal?(other)
    c = self <=> other
    !c.nil? && c == 0
  end

  def !=(other) = !(self == other)
  def ===(other) = self == other

  def <(other)
    c = self <=> other
    __sp_time_cmp_failed(other) if c.nil?
    c < 0
  end

  def <=(other)
    c = self <=> other
    __sp_time_cmp_failed(other) if c.nil?
    c <= 0
  end

  def >(other)
    c = self <=> other
    __sp_time_cmp_failed(other) if c.nil?
    c > 0
  end

  def >=(other)
    c = self <=> other
    __sp_time_cmp_failed(other) if c.nil?
    c >= 0
  end

  def between?(min, max) = self >= min && self <= max

  private def __sp_time_cmp_failed(other)
    what = case other
           when nil, true, false, Symbol, Integer, Float then other.inspect
           else other.class
           end
    raise ArgumentError, "comparison of #{self.class} with #{what} failed"
  end
end
