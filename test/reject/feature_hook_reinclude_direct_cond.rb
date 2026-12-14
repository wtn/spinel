# spinel: reject-unsupported: a mixin hook that mixes its module
# ... a hook that includes its module again by a direct call under a condition.
module Feature
  def self.append_features(base)
    puts "af #{base}"
    unless $e
      $e = true
      base.include(Feature)
    end
    super
  end
end
class First; include Feature; end
p :ok
