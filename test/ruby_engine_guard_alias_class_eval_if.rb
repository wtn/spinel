# Receiverless string `class_eval` inside a core-class alias reopening must
# keep `if RUBY_ENGINE == ...` guards at run time.
Target = String

class Target
  class_eval "def ==(other) = true"
end

if RUBY_ENGINE == "jruby"
  puts :yes
else
  puts :no
end
puts(RUBY_ENGINE == "jruby")
