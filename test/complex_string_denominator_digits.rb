# A rational-syntax denominator in a Complex string is digits only, as in
# CRuby: a sign, a leading "." or an exponent ends the number there, so
# String#to_c stops at the slash and Complex() raises
def t(s)
  p Complex(s)
rescue ArgumentError, ZeroDivisionError => e
  puts "#{e.class}: #{e.message}"
end
def to_c(s)
  c = s.to_c
  p [c.real.to_f, c.imaginary.to_f]
rescue ZeroDivisionError => e
  puts "#{e.class}: #{e.message}"
end
%w[1/-0 1/+0 1/-2 1/+2 1/.5 1/-0.0 1/-0i 2+1/-0i 3+1/+2i 1/2e1 1/0.5 3+1/2.5i].each do |s|
  t(s)
  to_c(s)
end
%w[1/2 3+1/4i 1/20e1].each { |s| to_c(s) }
