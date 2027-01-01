# spinel: int64
# the parts of a Complex read from a String are exact: an Integer past 2**53, and a
# fraction, whose denominator is digits alone
def read(s)
  strict = begin
    Complex(s).inspect
  rescue ArgumentError, ZeroDivisionError => e
    "#{e.class}: #{e.message}"
  end
  loose = begin
    s.to_c.inspect
  rescue ZeroDivisionError => e
    e.class.to_s
  end
  soft = begin
    Complex(s, exception: false).inspect
  rescue ZeroDivisionError => e
    e.class.to_s
  end
  puts "#{s.inspect}: #{strict}, #{loose}, #{soft}"
end

%w[2/-1 2/+1 1/-2i 1+1/-2i 1@3/-4 1/_2i 1/i 1/ 1/2/3i].each { |s| read(s) }
%w[1/0.5 1/0.5i 1/2.5 1/2e1 1/3e2i 1+1/2.5i 1/0i 1/00 1@1/0].each { |s| read(s) }
%w[1.5/2 1.5/2i -1.5/3+2.5/5i 1e1/2 1.25e2/5i 1e-2/3i .5/2 0.1/3 3.0/1 1e18/3i 1_0/2_0i].each { |s| read(s) }
%w[0/5 0/5i 0.0/5i 1+0/5i -0.0/5 0.0i -0.0 1.5/2@0].each { |s| read(s) }
%w[9007199254740993 9007199254740993i -9223372036854775807+9223372036854775807i 9007199254740993/2i 1/9007199254740993].each { |s| read(s) }
%w[1+2i 1+2j 1-2J I -j 1@2 1.5+2.5I 1/3-2/3j 1_000i].each { |s| read(s) }

20.times do |n|
  s = "#{n}." + "5/" + (n + 1).to_s + "+#{n}/7j"
  t = +"" << s
  puts "#{s} #{s.to_c} #{Complex(t)} #{s.to_c == Complex(Rational(2 * n + 1, 2 * n + 2), Rational(n, 7))}"
end
p Complex("1/2").real.class, Complex("3").real.class, Complex("3.0").real.class
p Complex("nope", exception: false), (Complex("nope") rescue "raises")
# a part past 64 bits is no error where the string is invalid or the part is not taken
["1+99999999999999999999", "1+99999999999999999999x", "1+2/99999999999999999999z", "1.5+99999999999999999999", "1@99999999999999999999", "0@99999999999999999999"].each do |s|
  puts "#{s.inspect}: #{(Complex(s) rescue $!.class).inspect}, #{s.to_c}, #{Complex(s, exception: false).inspect}"
end
["99999999999999999999 1", "99999999999999999999x", "1+99999999999999999999ix", "1/99999999999999999999@2x"].each do |s|
  puts "#{s.inspect}: #{(Complex(s) rescue $!.class).inspect}, #{Complex(s, exception: false).inspect}"
end
