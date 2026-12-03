# chars / bytes / lines / codepoints given a Proc as their block argument:
# the proc is called for each element, and the call answers the receiver,
# as CRuby does (each_char takes it too)
pr = proc { |b| p b }
p "ab".bytes(&pr)
p "ab".chars(&pr), "a\nb".lines(&pr), "ab".codepoints(&pr)
r = []
q = proc { |x| r << x }
p "xy".each_char(&q), r
