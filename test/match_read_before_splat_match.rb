# $1 and the like, read ahead of a splat or a double splat whose value matches
def sp(*a) = a
def two(a, b) = [a, b]
def opt(a, b = 0, *r) = [a, b, r]
def kw(a, k: 0) = [a, k]
def kr(a, **o) = [a, o]
def bl(a, *r) = yield(a, *r)
def matched(s) = [s[/(q)/]]
class Box
  attr_reader :a
  def initialize(*a) = @a = a
  def m(*a) = a
end

s = "zq"
"xaby" =~ /(a)(b)/; p sp($1, *[s[/(q)/]], $1)
"xaby" =~ /(a)(b)/; p two($2, *["q"[/(q)/]])
"xaby" =~ /(a)(b)/; p opt($&, *[s[/(q)/], 2])
"xaby" =~ /(a)(b)/; p sp($`, $', $+, $~[1], *[s[/(q)/]])
"xaby" =~ /(a)(b)/; p kw($1, **{ k: s[/(q)/] })
"xaby" =~ /(a)(b)/; p kr($1, j: 1, **{ k: s[/(q)/] })
"xaby" =~ /(a)(b)/; p kr($1, "x#{s[/(q)/]}": 1)
"xaby" =~ /(a)(b)/; p Box.new($1, *[s[/(q)/]]).a
"xaby" =~ /(a)(b)/; p Box.new.m($1.upcase, *[s[/(q)/]])
"xaby" =~ /(a)(b)/; p [0, Box.new][1].m($1, *[s[/(q)/]])
"xaby" =~ /(a)(b)/; p sp("<#{$1}>", *["zq".sub(/(q)/) { $1 * 2 }], $1)
"xaby" =~ /(a)(b)/; p sp($1, *matched(s), $1)
"xaby" =~ /(a)(b)/; bl($1, *[s[/(q)/]]) { |*q| p q }
"ab cd".gsub(/(\w)(\w)/) { p sp($1, *[s[/(q)/]], $1); "" }
def inside(s) = s =~ /(z)/ && [sp($1, *[s[/(q)/]]), $1]
p inside(s)
