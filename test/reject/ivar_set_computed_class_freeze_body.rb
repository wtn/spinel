# A receiverless freeze in a class body freezes the class, and CRuby raises
# FrozenError for an ivar write on it. A computed name on a Class value is
# refused where the program freezes a Class.
class H
  freeze
end

def set(k, n, v) = k.instance_variable_set(n, v)

p set(H, "@f", 1)
