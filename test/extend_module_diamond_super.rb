# super through an extended module whose includes share a module (a
# diamond) runs in CRuby's ancestry order: each include puts the included
# module's ancestry in after the module, skipping one already there, so
# `Dia` (include L; include Rr; both include Base1) is Dia, Rr, L, Base1,
# as the same module included in a class is.
module Base1; def who = [:base1, super]; end
module L; include Base1; def who = [:l, super]; end
module Rr; include Base1; def who = [:r, super]; end
module Dia; include L; include Rr; end
class K; def who = :k; end
x = K.new; x.extend(Dia); p x.who
class C2 < K; include Dia; end
p C2.new.who
module Inner; def w = [:inner, super]; end
module Side; def w = [:side, super]; end
module Ext; include Inner; include Side; def w = [:ext, super]; end
class K2; def w = :k2; end
y = K2.new; y.extend(Ext); p y.w
z = K.new; z.extend(L); z.extend(Rr); p z.who
