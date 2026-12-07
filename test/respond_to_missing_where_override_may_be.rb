# respond_to_missing? is asked of a receiver that may be, but is not, of a class
# that defines respond_to? (a boxed value, or one whose subclass defines it).
class Base
  def respond_to_missing?(name, include_private = false)
    name.to_s.start_with?("dyn_")
  end
end

class Sub < Base
  def respond_to?(name, include_private = false)
    name == :forced || super
  end
end

class Plain < Base
end

o = Object.new
def o.respond_to?(name, include_private = false)
  name == :sing || super
end

class RM
  def respond_to_missing?(name, include_private = false)
    name == :rm_ok
  end
end

class Own
  def respond_to?(name, include_private = false)
    name == :own || super
  end
end

[Sub.new, Plain.new, RM.new, Own.new, o, 1, nil].each do |x|
  p x.respond_to?(:dyn_a), x.respond_to?(:forced), x.respond_to?(:rm_ok), x.respond_to?(:sing)
end
