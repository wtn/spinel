# A method_missing forwarder that runs any?, all? and find { } on a String
# Array beside an each_with_index with a two-parameter block: the forward's
# parameter holds a String's handle there, and the predicate loops take the
# element as that handle.
class SW
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
end
s = SW.new(%w[a bb])
p s.any? { |x| x.size > 1 }, s.all? { |x| x.size > 0 }, s.find { |x| x.size > 1 }
p s.count { |x| x.size > 1 }, s.none? { |x| x.empty? }
s.each_with_index { |x, i| p [x, i] }
