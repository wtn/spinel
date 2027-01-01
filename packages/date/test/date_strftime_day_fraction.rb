# Date#strftime writes the time of a day fraction
require "date"

d = Date.new(2001, 2, 3)
FORMATS = ["%F %T.%N", "%H %I %k %l %M %S", "%L %3N %6N", "%p %P", "%s %Q", "%c", "%X", "%r", "%R", "%+", "%s.%L", "%T", "%H:%M:%S"]
[d - Rational(79, 86400), d + Rational(1, 3), d + Rational(1, 10**9), d + 0.75, d + Rational(1, 2), d + Rational(43199, 86400), d,
 d + Rational(86399999999999, 86400 * 10**9), (d + 0.5) + 1, (d + 0.5) >> 1].each do |x|
  p FORMATS.map { |f| x.strftime(f) }
  p [x.to_s, x.httpdate, x.rfc2822, x.rfc3339, x.jisx0301, x.asctime, x.ctime, x.iso8601, x.rfc822]
end
[Rational(5, 7), Rational(1, 2), Rational(86399_999_500_000, 86400 * 10**9), Rational(1, 3 * 86400)].each do |f|
  p [Date.new(1582, 10, 4) + f, Date.new(1970, 1, 1) + f, DateTime.new(1969, 12, 31) + f].map { |x| x.strftime("%Q %s %L") }
end
t = DateTime.new(2001, 2, 3, 4, 5, 6, "+07:00")
p t.asctime, t.rfc2822, t.rfc3339, t.httpdate
