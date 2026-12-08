# include calls Feature.append_features(A) in CRuby, which returns false and
# leaves A without the module's methods. Spinel makes the mixin without calling
# the override, so the def is refused whether or not its body calls super.
module Feature
  def self.append_features(base) = false

  def hello = "hello"
end

class A
  include Feature
end

p A.new.respond_to?(:hello)
