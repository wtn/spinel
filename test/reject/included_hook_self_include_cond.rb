# spinel: reject-unsupported: a mixin hook that mixes its module into a class it defines again, which may not end
$n = 0
module Feature
  def self.included(base)
    $n += 1
    puts "inc #{base}"
    base.include(Feature) if $n < 3
  end
end
class First; include Feature; end
p :ok, $n
