# frozen_string_literal: true
require_relative 'formats'

class FormatsToken
  def inspect = "#<token>"
end
p CextFormats::VERSION
p CextFormats.items([3, 4])
[7, "text", :sym, nil, [1, "a"], {b: 2}, 2.5, FormatsToken.new].each do |value|
  CextFormats.fail_with(value)
rescue TypeError => e
  p e.message
end
p CextFormats.sizes

# to_s and inspect run without the extension lock: a thread in them may format too.
class FormatsThreaded
  def to_s = Thread.new { CextFormats.to_text("in") }.join(10)&.value || "stalled"
  def inspect = Thread.new { CextFormats.inspected(:in) }.join(10)&.value || "stalled"
end
class FormatsLeaving
  def initialize(how) = @how = how
  def to_s
    raise TypeError, "from to_s" if @how == :raise
    throw :out, "thrown"
  end
end
p CextFormats.to_text(FormatsThreaded.new)
p CextFormats.inspected(FormatsThreaded.new)
begin
  CextFormats.raised(FormatsThreaded.new)
rescue ArgumentError => e
  p e.message
end
begin
  CextFormats.symbol(FormatsThreaded.new)
rescue TypeError => e
  p e.message
end
begin
  CextFormats.to_text(FormatsLeaving.new(:raise))
rescue TypeError => e
  p e.message
end
p catch(:out) { CextFormats.to_text(FormatsLeaving.new(:throw)) }
p Thread.new { CextFormats.to_text(FormatsThreaded.new) }.join(20)&.value
