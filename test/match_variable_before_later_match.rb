# A match variable is read in its place, ahead of a match a later operand makes
v = "abcb"

p(v.gsub(/(b)/) { $1 + "q".gsub(/q/) { "r" } })
p(v.sub(/(b)/) { $1 + "q".sub(/(q)/) { $1 * 2 } })
p(v.dup.sub!(/(b)/) { |m| $1 + "q".gsub(/q/) { "r" } })
p(v.dup.gsub!(/(a)(b)/) { $2 + "q".gsub(/(q)/) { $1.upcase } + $1 })
p(v.gsub(/(?<n>b)/) { $~[:n] + "q".gsub(/q/) { "r" } })
p(v.gsub(/(b)/) { $& + "q".scan(/(.)/) { |x| x } })
p(v.gsub(/(b)/) { $` + "q".match(/(q)/) { |m| m[1] } })
v.scan(/(b)/) { puts $1 + "q".gsub(/q/) { "r" } }

# outside of a block
v =~ /(b)(c)/
p($1 + "q".gsub(/q/) { "r" })
v =~ /(b)(c)/
p($2.center(5, "q".gsub(/q/) { "r" }))
v =~ /(b)(c)/
p($' + "q".gsub(/q/) { "r" } + $'.inspect)
v =~ /(b)(c)/
p($+ + "q".scan(/(.)/) { |x| x })

# a later operand runs a block that shares the frame
def yielder = yield
v =~ /(b)/
p($1 + yielder { "q" =~ /(q)/; "u" } + $1)

# a method has match variables of its own
def other(s) = s =~ /(q)/ ? $1 : "no"
v =~ /(b)/
p($1 + other("q") + $1)

case v
when /(c)/ then p($1 + "q".gsub(/q/) { "r" })
end
