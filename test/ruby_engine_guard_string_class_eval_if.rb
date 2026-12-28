# Receiverless string `class_eval` inside a reopened `String` must keep
# `if RUBY_ENGINE == ...` guards at run time.
class String
  class_eval "def ==(other) = true"
end

if RUBY_ENGINE == "jruby"
  puts :yes
else
  puts :no
end
puts(RUBY_ENGINE == "jruby")
