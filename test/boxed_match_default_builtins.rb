# A boxed =~ and !~ on values no class of the program answers for: CRuby's rules for each receiver and operand
def t(l); puts "#{l}: #{yield.inspect}"; rescue Exception => e; puts "#{l}: #{e.class} #{e.message[0,80]}"; end
class Bar; end
x = 1; r = /a/; s = "a"; n = nil
[Bar.new, 3, "ab", :ab, nil, true, [1], /a/].each do |o|
  t("#{o.class} =~ int") { o =~ x }
  t("#{o.class} =~ re") { o =~ r }
  t("#{o.class} =~ str") { o =~ s }
  t("#{o.class} =~ nil") { o =~ n }
  t("#{o.class} !~ int") { o !~ x }
  t("#{o.class} !~ re") { o !~ r }
  t("#{o.class} !~ str") { o !~ s }
  t("#{o.class} !~ nil") { o !~ n }
end
