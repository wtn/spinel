# A method a program adds to Range, or prepends to it (activesupport's
# CompareWithRange and RangeWithFormat), runs for a Range of Strings, Floats,
# Times or Dates as it does for one of Integers.
require "date"

module CompareWithRange
  def ===(value)
    if value.is_a?(::Range)
      cover?(value)
    else
      super
    end
  end

  def include?(value)
    if value.is_a?(::Range)
      cover?(value)
    else
      super
    end
  end
end
Range.prepend(CompareWithRange)

module RangeWithFormat
  RANGE_FORMATS = {
    db: -> (start, stop) do
      if start && stop
        case start
        when String then "BETWEEN '#{start}' AND '#{stop}'"
        else
          "BETWEEN '#{start.to_s}' AND '#{stop.to_s}'"
        end
      end
    end
  }.freeze

  def to_fs(format = :default)
    if formatter = RANGE_FORMATS[format]
      formatter.call(self.begin, self.end)
    else
      to_s
    end
  end
end
Range.prepend(RangeWithFormat)

class Range
  def ends = [first, last]
  def span_s = "#{self.begin}..#{self.end}#{exclude_end? ? '!' : ''}"
  def both = [min, max, count]
  def cv(x) = cover?(x)
  def sole
    raise ArgumentError, "infinite range" if self.begin.nil? || self.end.nil?
    raise ArgumentError, "not one item" unless count == 1
    first
  end
  alias :overlaps? :overlap?
end

p (1..5).include?(2..3)
p ("a".."d").include?("c")
p ("a".."d").include?("e")
p ("a".."d") === "c"
p ("a".."d") === ("b".."c")
p (1.0..10.0).include?(2.0...5.0)
p (1.0..10.0) === 3.0
p (1.0..10.0).include?(11.0)
p ("a".."z").to_fs(:db)
p (1..3).to_fs(:db)
p (1.0..2.0).to_fs
p ("a".."c").to_fs

t = Time.at(0)
p (t..t + 60).include?(t + 30)
p (t..t + 60).include?(t + 90)
p (t..t + 60) === (t + 10..t + 20)
d = Date.new(2020, 1, 1)

p (1.0..2.0).ends, ("a".."c").ends, (1..3).ends
p (t..t + 60).ends.map(&:to_i), (d..d + 2).ends.map(&:to_s)
p (1..3).span_s, (1.0...2.0).span_s, ("a".."c").span_s
p (1..3).both, ("a".."c").both
p (1.0..2.0).cv(1.5), ("a".."d").cv("c")
p (5..5).sole, ("a".."a").sole
begin
  ("a".."c").sole
rescue => e
  p e.class
end
p (1..5).overlaps?(3..8), ("a".."f").overlaps?("d".."z"), (1.0..2.0).overlaps?(3.0..4.0)

ranges = [1..3, 1.0..2.0, "a".."c", t..t + 5, d..d + 1]
ranges.each { |r| p [r.first.class, r.last.class, r.ends.size, r.span_s.size > 3] }
