$stderr = $stdout
if RUBY_VERSION >= "3.0"
  def Warning.warn(m, category: nil) = puts("own #{m.inspect} #{category.inspect}")
end
unless defined?(JRUBY_VERSION)
  module Warning
    class << self
      alias other_warn warn
    end
  end
end
warn "x"
warn "y", category: :experimental
