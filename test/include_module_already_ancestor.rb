# An include skips a module that is among the ancestors already: the module
# stays where it is, behind the methods of the module that brought it first.
# `module Dia; include L; include Rr; end` with L and Rr both including Base1
# has the ancestors [Dia, Rr, L, Base1], so L#who is ahead of Base1#who.
module Base1; def who = :base1; def chain = [:base1]; def only = :b1; end
module L; include Base1; def who = :l; def chain = [:l] + super; end
module Rr; include Base1; def chain = [:rr] + super; end
module Dia; include L; include Rr; def chain = [:dia] + super; end
class X1; include Rr; include L; end
class X2; include Rr; include L; include Dia; end
class X3; include L; include Dia; end
class X4; include Rr; include Dia; end
class X5; include L; include Rr; include Dia; end
class X6; include Base1; include Dia; end
[X1, X2, X3, X4, X5, X6].each { |k| o = k.new; p [k, o.who, o.chain, o.only] }
[X1, X2, X3, X5, X6].each { |k| p k.ancestors.take_while { |a| a != Object } }
class F1; extend L; extend Rr; end
class F2; extend Dia; end
class F3; extend Rr; extend L; extend Dia; end
p((F1.who rescue $!.class))
p((F1.chain rescue $!.class))
p((F2.who rescue $!.class))
p((F2.chain rescue $!.class))
p((F3.who rescue $!.class))
p((F3.chain rescue $!.class))
p((F1.is_a?(L) rescue $!.class))
p((F2.respond_to?(:only) rescue $!.class))
module Pre; def who = [:pre, super]; end
class G1; include Dia; prepend Pre; end
p((G1.new.who rescue $!.class))
p((G1.ancestors.take(6) rescue $!.class))
class G2; include Rr; def who = [:g2, super]; end
class G3 < G2; include Dia; end
p((G3.new.who rescue $!.class))
p((G3.new.chain rescue $!.class))
p((G3.ancestors.take(6) rescue $!.class))
class G4; include Rr; end
class G4; include Dia; end
p((G4.new.who rescue $!.class))
p((G4.new.chain rescue $!.class))
module Deep; include Dia; def who = [:deep, super]; end
class H1; include Base1; include Deep; end
p((H1.new.who rescue $!.class))
p((H1.new.chain rescue $!.class))
p((H1.ancestors.take(6) rescue $!.class))

class C2; include Dia; def chain = [:c2] + super; end
p C2.new.who
p C2.new.chain
p C2.ancestors.take(5)
p C2.new.is_a?(Base1), C2.include?(L), C2 < Rr
class C3; include L; include Rr; end
p C3.new.who, C3.ancestors.take(4)
class C4; include Rr; include L; end
p C4.new.who, C4.ancestors.take(4)
class C5; include Base1; include L; end
p C5.new.who, C5.ancestors.take(3)
class P1; include Base1; end
class C6 < P1; include L; end
p C6.new.who, C6.ancestors.take(4)
module Lone; def who = :lone; end
class C7; include L; include Lone; include L; end
p C7.new.who, C7.ancestors.take(4)
class P2; include Base1; def who = :p2; end
class C8 < P2; include Rr; end
p C8.new.who, C8.new.chain, C8.ancestors.take(4)
module Top; include Dia; end
class C9; include Top; end
p C9.new.who, C9.new.chain
class C10; include Rr; include L; include Dia; end
p C10.new.who, C10.new.chain
module M2; include Rr; def other = :m2; end
class C11; include L; include M2; end
p C11.new.who, C11.new.chain, C11.new.other
