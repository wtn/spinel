# CRuby raises FrozenError for an ivar write on a frozen Class. A computed
# name on a Class value is refused where the program freezes a Class.
class H
end

def set(k, n, v) = k.instance_variable_set(n, v)

H.freeze
p set(H, "@f", 1)
