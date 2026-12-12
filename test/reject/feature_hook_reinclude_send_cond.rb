# spinel: reject-unsupported: a mixin hook that mixes its module
# ... a hook that includes its module again through send under a condition: CRuby runs append_features twice.
module Feature
  def self.append_features(base)
    puts "af #{base}"
    unless $e
      $e = true
      base.send(:include, Feature)
    end
    super
  end
end
class First; include Feature; end
p :ok
