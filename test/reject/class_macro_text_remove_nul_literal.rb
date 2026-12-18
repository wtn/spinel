# A literal name with an embedded NUL in the remove_method pair must not
# compare equal to `def a` via NUL-terminated C strings.
class Opts
  def self.memoized
    class_eval <<-'RUBY', __FILE__, __LINE__ + 1
      remove_method("a\0b") if method_defined?("a\0b", false)
      def a() 1; end
    RUBY
  end
end
class Env < Opts
  memoized
end
p Env.new.a
