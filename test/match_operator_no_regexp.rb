# `=~` on a String or a Symbol with an operand which is no Regexp raises as CRuby does
def t
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message.lines.first}"
end

s = "abc"
y = :abc
t { "abc" =~ 1 }
t { :abc =~ 1 }
t { s =~ 1.5 }
t { s =~ :b }
t { s =~ [1] }
t { s =~ {a: 1} }
t { s =~ (1..2) }
t { s =~ Object.new }
t { y =~ 2 }
t { y =~ "b" }
t { y =~ nil }
t { y =~ true }
