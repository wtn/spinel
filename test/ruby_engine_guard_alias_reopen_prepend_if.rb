# Reopening String through a constant alias with `prepend` must keep
# `if RUBY_ENGINE == ...` guards at run time instead of folding them in the
# parser's early scan.
module Flip
  def ==(other) = true
end

Target = String

class Target
  prepend Flip
end

if RUBY_ENGINE == "jruby"
  puts :yes
else
  puts :no
end
puts(RUBY_ENGINE == "jruby")
