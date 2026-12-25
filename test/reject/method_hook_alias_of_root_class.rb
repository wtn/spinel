# An alias in `class << ::K` is ::K's hook: Host::K's method of the same name is
# no hook, and its define_method by a computed name is refused
class K
  def self.hook(n) = nil
end
class Host
  class K
    def self.hook(n)
      r = define_method("w_#{n}") { 1 }
      p r
    end
    hook(:x)
  end
  class << ::K
    alias method_added hook
  end
end
p Host::K.new.w_x
