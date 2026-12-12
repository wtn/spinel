# spinel: reject-unsupported: a mixin from inside a mixin hook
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
