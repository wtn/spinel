# A constant name that is no Symbol or String is CRuby's TypeError, and the
# own-only const_get names the first segment the receiver lacks.
module M; X = 1; end
class C; OWN = 1; end
def t = (p yield) rescue puts("#{$!.class}: #{$!.message}")
t { M.const_defined?(3) }
t { M.const_defined?(3, false) }
t { M.const_defined?(nil, false) }
t { M.const_defined?([1], true) }
t { M.const_get(3, false) }
t { M.const_get(3) }
k = [3, :X][0]
t { M.const_defined?(k, false) }
t { M.const_defined?(k) }
t { C.const_get("C::OWN", false) }
t { C.const_get("C::OWN") }
t { C.const_get("M::X", false) }
t { C.const_get("C::NO", false) }
