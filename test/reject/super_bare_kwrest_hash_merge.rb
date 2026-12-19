# A bare super from a method that takes ** into a builtin the lowering does not
# pass the arguments of right is refused, as it was before bare ** supers into
# String and Array methods were lowered (an empty ** is never a positional Hash).
class HB < Hash;
def merge(*, **) = super;
end;
h = HB.new;
h[:a] = 1;
p h.merge({b: 5})
