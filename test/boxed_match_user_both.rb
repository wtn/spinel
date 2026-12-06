# A boxed !~ beside a class that defines !~ and another that defines only =~: each answers with its own, the rest as CRuby
def t(l); puts "#{l}: #{yield.inspect}"; rescue Exception => e; puts "#{l}: #{e.class} #{e.message[0,80]}"; end
class Foo; def =~(o) = 7; end
class Own; def !~(o) = :own; end
class Bar; end
x = 1; r = /a/; s = "a"
[Foo.new, Own.new, Bar.new, 3, "ab", :ab, nil, [1]].each do |o|
  t("#{o.class} int") { o !~ x }
  t("#{o.class} re") { o !~ r }
  t("#{o.class} str") { o !~ s }
end
