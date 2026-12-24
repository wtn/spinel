# A boxed !~ answers a class's own !~ for a Regexp, Integer or String operand, and the rest as CRuby
def t(l); puts "#{l}: #{yield.inspect}"; rescue Exception => e; puts "#{l}: #{e.class} #{e.message[0,80]}"; end
class Own; def !~(o) = :own; end
class Bar; end
x = 1; r = /a/; s = "a"
[Own.new, Bar.new, 3, "ab", :ab, nil, [1]].each do |o|
  t("#{o.class} =~ int") { o =~ x }
  t("#{o.class} !~ int") { o !~ x }
  t("#{o.class} !~ re") { o !~ r }
  t("#{o.class} !~ str") { o !~ s }
end
