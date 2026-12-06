# delete_prefix! and delete_suffix! with an argument of several types: a String works, another raises TypeError
def f(s, sep)
  s.delete_prefix!(sep)
  s.delete_suffix!(sep)
  s
end
def g(s, sep)
  r = [s.delete_prefix!(sep), s.delete_suffix!(sep)]
  [r, s]
end
x = ["-", 1].first
y = [1, "-"].first
p f("-a-".dup, x)
p((f("-a-".dup, y) rescue $!.message))
p g("-a-".dup, x), g("a".dup, x)
p((g("-a-".dup, y) rescue $!.message))
sb = +"-q-"
sb.delete_prefix!(x)
p sb
def param(string, separator: "-")
  separator ||= ""
  out = string.dup
  unless separator.empty?
    out.delete_prefix!(separator)
    out.delete_suffix!(separator)
  end
  out
end
p param("-ab-"), param("-ab-", separator: nil)
p((param("-ab-", separator: :x) rescue $!.class))
