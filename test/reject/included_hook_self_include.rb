# spinel: reject-unsupported: a mixin hook that mixes its module into a class it defines again, which may not end
module Feature
  def self.included(base)
    puts "inc #{base}"
    base.include(Feature)
  end
end
class First; include Feature; end
p :ok
