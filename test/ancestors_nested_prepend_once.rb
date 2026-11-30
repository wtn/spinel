# A module that a superclass supplies through a prepended module's own
# prepend is listed once, when both prepends ran before the include.
module M1; end
module P1; prepend M1; end
class A1; prepend P1; end
class B1 < A1; include M1; end
p B1.ancestors
p B1.ancestors.count(M1)
# the prepends in the other order
module M2; end
module P2; end
class A2; prepend P2; end
module P2; prepend M2; end
class B2 < A2; include M2; end
p B2.ancestors
# the inner prepend after the include
module M3; end
module P3; end
class A3; prepend P3; end
class B3 < A3; include M3; end
module P3; prepend M3; end
p B3.ancestors
# the outer prepend after the include
module M4; end
module P4; prepend M4; end
class A4; end
class B4 < A4; include M4; end
class A4; prepend P4; end
p B4.ancestors
# both after the include
module M5; end
module P5; end
class A5; end
class B5 < A5; include M5; end
module P5; prepend M5; end
class A5; prepend P5; end
p B5.ancestors
# two levels of nested prepend
module M6; end
module Q6; prepend M6; end
module P6; prepend Q6; end
class A6; prepend P6; end
class B6 < A6; include M6; end
p B6.ancestors
# a module the nested prepend includes
module M7; end
module Q7; include M7; end
module P7; prepend Q7; end
class A7; prepend P7; end
class B7 < A7; include M7; end
p B7.ancestors
# the superclass's superclass
class C1 < B1; include M1; end
p C1.ancestors
# a module included into a prepended module after the prepend
module M8; end
module P8; end
module Q8; include M8; end
class A8; prepend P8; prepend Q8; end
module P8; include M8; end
p A8.ancestors.take(5)
# the late include finds the module after the prepended module
module M9; end
module P9; end
module Q9; include M9; end
class A9; prepend Q9; prepend P9; end
module P9; include M9; end
p A9.ancestors.take(5)
# a prepend zone that late includes make longer than the program has modules
module L1; end
module L2; end
module L3; end
module L4; end
module L5; end
module L6; end
module L7; end
module L8; end
module L9; end
module L10; end
module L11; end
module L12; end
module L13; end
module L14; end
module L15; end
module L16; end
module L17; end
module L18; end
module L19; end
module L20; end
module Z1; end
module Z2; end
module Z3; end
module Z4; end
module Z5; end
module Z6; end
module Z7; end
module Z8; end
module Z9; end
module Z10; end
module S; end
class W; prepend Z1; prepend Z2; prepend Z3; prepend Z4; prepend Z5; prepend Z6; prepend Z7; prepend Z8; prepend Z9; prepend Z10; end
module Z1; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z2; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z3; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z4; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z5; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z6; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z7; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z8; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z9; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
module Z10; include L1; include L2; include L3; include L4; include L5; include L6; include L7; include L8; include L9; include L10; include L11; include L12; include L13; include L14; include L15; include L16; include L17; include L18; include L19; include L20; end
class W; prepend S; end
a = W.ancestors
p a.size, a.first(3), a.index(W), a.count(L1)
p W.include?(S), W.new.is_a?(Z1)
# a late include of a module the zone has after the prepended module
module N0; end
module N1; end
module N2; end
module N3; end
class C10; end
module N1; include N3; end
class C10; prepend N0; end
class C10; prepend N1; end
class C10; prepend N2; end
module N2; include N0; end
p C10.ancestors.take_while { |x| x != Object }
