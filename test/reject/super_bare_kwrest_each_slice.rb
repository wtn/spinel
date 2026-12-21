# A bare super from a method that takes ** into a builtin the lowering does not
# pass the arguments of right is refused, as it was before bare ** supers into
# String and Array methods were lowered (an empty ** is never a positional Hash).
class AB < Array;
def each_slice(*, **, &b) = super;
end;
r = [];
AB.new([1, 2, 3]).each_slice(2) { |s| r << s };
p r
