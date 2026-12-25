# An instance of a String or Range subclass in `when` and `in` runs the
# builtin's ===, ahead of a === which the program gives Kernel or Object.
module Kernel
  def ===(o) = true
end
class Label < String; end
class Short < Label; end
class Span < Range; end
class Own < String
  def ===(o) = o == "own"
end
class Plain; end

label, short, span = Label.new("b"), Short.new("b"), Span.new(1, 3)
["a", "b", 2, 9, nil, [1], :b].each do |v|
  r = [label, short, span, Own.new("b"), Plain.new].map do |w|
    case v
    when w then :y
    else :n
    end
  end
  p r
  p [(case v when label then :y else :n end), (case v when span then :y else :n end), (case v when Plain.new then :y else :n end)]
  p [(case v; in ^label then :y; else :n; end), (case v; in ^span then :y; else :n; end)]
end

# subjects of one known type
p((case "a" when Label.new("b") then :y else :n end), (case "b" when Short.new("b") then :y else :n end))
p((case "own" when Own.new("b") then :y else :n end), (case "a" when Plain.new then :y else :n end))
p((case 2 when span then :y else :n end), (case 2.5 when span then :y else :n end), (case 2 when label then :y else :n end))
p((case "b"; in ^label then :y; else :n; end), (case 7; in ^span then :y; else :n; end), (case Rational(5, 2); in ^(Label.new("b")) then :y; else :n; end))
case { k: 2, s: "b" }
in { k: ^span, s: ^label } then p :hash
end
