# A method_missing forwarder that runs any?, all?, none? or count beside an
# each_with_index with a two-parameter block: the forward's parameter takes
# nil in one arm, and the predicate's loop reads the element with it.
class W
  def initialize(o) = @o = o
  def method_missing(m, *args, &block) = @o.__send__(m, *args, &block)
end
w = W.new([4, 1, 3])
p w.any?, w.all?, w.none?, w.count
p w.any? { |x| x > 3 }, w.all? { |x| x > 0 }, w.none? { |x| x > 9 }, w.count { |x| x > 1 }
w.each_with_index { |x, i| p [x, i] }
p w.find { |x| x < 4 }
