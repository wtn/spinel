# A module that a reopened builtin supplies through a prepended module's
# own prepend is listed once, at the place the prepend zone puts it.
module M1; end
module P1; prepend M1; end
class Array; prepend P1; end
class X < Array; include M1; end
p X.ancestors.take(5)
p X.ancestors.count(M1)
module M2; end
module Q2; include M2; end
module P2; prepend Q2; end
class Hash; prepend P2; end
class Y < Hash; include M2; end
p Y.ancestors.take(5)
module M3; end
module P3; prepend M3; end
class Object; prepend P3; end
class Z; include M3; end
p Z.ancestors
p Z.include?(M3)
# a module included into a prepended module after the prepend
module M4; end
module P4; end
module Q4; include M4; end
class Range; prepend P4; prepend Q4; end
module P4; include M4; end
p Range.ancestors.take(5)
# two prepended modules that prepend the same module
module M5; end
module N5; end
module P5; prepend M5; prepend N5; end
module Q5; prepend M5; end
class String; prepend P5; prepend Q5; end
p String.ancestors.take(5)
module P6; prepend Enumerable; end
module Q6; prepend Enumerable; end
class Struct; prepend P6; prepend Q6; end
p Struct.ancestors.count(Enumerable)
p Struct.ancestors.take(4)
# a late prepend into a prepended module goes in before it
module K0; end
module K1; end
module K2; end
module K3; end
module K4; end
class Integer; prepend K0; end
class Integer; prepend K2; end
class Integer; include K3; end
class Integer; prepend K3; end
class Integer; prepend K2; end
module K3; include K0; end
class Integer; prepend K4; end
module K2; prepend K0; end
module K2; include K1; end
class Integer; prepend K0; end
p Integer.ancestors.take_while { |x| x != Object }
