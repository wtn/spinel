# A chained constant alias of String prepended with a module defining `==`
# must keep `if RUBY_ENGINE == ...` guards at run time.
class String; end

module Flip
  def ==(other) = true
end

Base = String
Target = Base
Target.prepend(Flip)

if RUBY_ENGINE == "jruby"
  puts :yes
else
  puts :no
end
puts(RUBY_ENGINE == "jruby")
