# include calls Feature.append_features(A) before the mixin, and the override's
# own work runs there. Spinel makes the mixin without calling it, so the def is refused.
module Feature
  def self.append_features(base)
    puts "append_features #{base}"
    super
  end
end

class A
  include Feature
end
