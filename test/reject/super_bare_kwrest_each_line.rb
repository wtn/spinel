# A bare super from a method that takes ** into a builtin the lowering does not
# pass the arguments of right is refused, as it was before bare ** supers into
# String and Array methods were lowered (an empty ** is never a positional Hash).
class SB < String;
def each_line(*, **, &b) = super;
end;
r = [];
SB.new("a
b").each_line { |l| r << l };
p r
