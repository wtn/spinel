# Hooks#append_features is Feature.append_features through `extend Hooks`, and
# include of Feature calls it, so the def is refused.
module Hooks
  def append_features(base)
    puts "append_features #{base}"
    super
  end
end

module Feature
  extend Hooks
end

class A
  include Feature
end
