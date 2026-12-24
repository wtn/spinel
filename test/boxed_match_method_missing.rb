# A boxed !~ on a class that answers =~ through method_missing is !(a =~ b)
def t(l); puts "#{l}: #{yield.inspect}"; rescue Exception => e; puts "#{l}: #{e.class} #{e.message[0,80]}"; end
class Mm; def method_missing(n, *a) = n == :=~ ? 5 : super; end
class Bar; end
[Mm.new, Bar.new, "ab", nil].each do |o|
  t("#{o.class} =~ int") { o =~ 1 }
  t("#{o.class} =~ re") { o =~ /a/ }
  t("#{o.class} !~ int") { o !~ 1 }
  t("#{o.class} !~ re") { o !~ /a/ }
  t("#{o.class} !~ str") { o !~ "a" }
end
