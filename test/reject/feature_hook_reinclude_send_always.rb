# spinel: reject-unsupported: a mixin hook that mixes its module
# ... the same without the condition: CRuby raises SystemStackError.
module Feature
  def self.append_features(base)
    puts "af #{base}"
    base.send(:include, Feature)
    super
  end
end
class First; include Feature; end
p :ok
