# prepend calls Feature.prepend_features(B) before the mixin; the def in
# `class << self` is Feature's singleton method, so it is refused.
module Feature
  class << self
    def prepend_features(base)
      puts "prepend_features #{base}"
      super
    end
  end
end

class B
  prepend Feature
end
