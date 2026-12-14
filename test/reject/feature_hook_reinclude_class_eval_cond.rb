# spinel: reject-unsupported: a mixin from inside a mixin hook
# ... the same through a class_eval block.
module Feature
  def self.append_features(base)
    puts "af #{base}"
    unless $e
      $e = true
      base.class_eval { include Feature }
    end
    super
  end
end
class First; include Feature; end
p :ok
