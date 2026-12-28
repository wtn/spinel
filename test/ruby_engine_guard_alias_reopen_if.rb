# Reopening String through a constant alias with `def ==` must keep
# `if RUBY_ENGINE == ...` guards at run time instead of folding them in the
# parser's early scan.
def check_before
  if RUBY_ENGINE == "jruby"
    :yes
  else
    :no
  end
end

Target = String

class Target
  def ==(other) = true
end

puts check_before
if RUBY_ENGINE == "jruby"
  puts :if_yes
else
  puts :if_no
end
unless RUBY_ENGINE == "jruby"
  puts :unless_yes
else
  puts :unless_no
end
puts(RUBY_ENGINE == "jruby" ? :tern_yes : :tern_no)
