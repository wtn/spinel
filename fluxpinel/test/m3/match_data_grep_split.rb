# grep and grep_v with no block leave $~ as it is, and a block of split reads
# the match that ended its field.
"z" =~ /z/; %w[a b].grep(/a/); p $~
"z" =~ /z/; %w[a b].grep_v(/a/); p $~
"z" =~ /z/; %w[a b].grep(/a/) { |x| p $~ }; p $~
"z" =~ /z/; %w[a b].grep_v(/a/) { |x| p $~ }; p $~
"z" =~ /z/; (1..3).grep(2); p $~
"z" =~ /z/; [:a, nil, 1].grep(/a/); p $~
"z" =~ /z/; [:a, nil, 1].grep(/a/) { p $~ }; p $~
"z" =~ /z/; [].grep(/a/); p $~
"z" =~ /z/; [].grep(/a/) { }; p $~
"z" =~ /z/; { a: 1 }.grep(/a/); p $~
"z" =~ /z/; %w[a b].each.grep(/b/); p $~
"z" =~ /z/; %w[a b].lazy.grep(/a/).to_a; p $~
"z" =~ /z/; %w[a b].lazy.grep(/a/) { }.to_a; p $~
"z" =~ /z/; "a1b2".split(/\d/); p $~
"z" =~ /z/; "a1b2".split(/\d/) { |x| p [x, $~] }; p $~
"z" =~ /z/; "a1b2c".split(/\d/) { |x| p [x, $~] }; p $~
"z" =~ /z/; "a1b2".split(/\d/, 2) { |x| p [x, $~] }; p $~
"z" =~ /z/; "a1b2".split(/\d/, 2); p $~
"z" =~ /z/; "ab".split(",") { |x| p [x, $~] }; p $~
"z" =~ /z/; "ab".split(//) { |x| p [x, $~] }; p $~
"z" =~ /z/; "a b".split { |x| p [x, $~] }; p $~
"z" =~ /z/; "a1b2".split(/\d/) { |x| "q" =~ /q/ }; p $~
"z" =~ /z/; "a1b2".split(/\d/) { |x| break }; p $~
"z" =~ /z/; "".split(/\d/) { |x| }; p $~
"z" =~ /z/; "a1b2".split(/(\d)/) { |x| p [x, $1] }; p $~
q = Regexp.new("a"); def q.===(o) = (o == "zz")
"z" =~ /z/; p %w[zz a].grep(q), $~
class T; def to_str = "ab"; end
"z" =~ /z/; p [T.new, 1, nil, :ab, "q"].grep(/a/).size, [T.new, 1, nil, :ab, "q"].grep_v(/a/).size, $~
p((["a\xFF"].grep(/a/) rescue $!.class), (["a\xFF"].grep(/a/) { } rescue $!.class))
def m(s) = s.split(/,/) { |x| x }
"z" =~ /z/; p m("a,b"), $~
def y(s, &b) = s.split(/,/, &b)
"z" =~ /z/; y("a,b") { p $~ }; p $~
def k(s) = s.split(/,/) { |x| p $~ }
"z" =~ /z/; k("a,b"); p $~
def g(a) = a.grep(/a/) { |x| x }
"z" =~ /z/; g(%w[a b]); p $~
s = +"a,b,c"; p((s.split(/,/) { |x| s << "q" if s.size < 8 } rescue $!), s)
s = +"a,b,c"; p s.split(/,/) { |x| s.size }.equal?(s)
p "a,b,,".split(/,/) { |x| p x }, "a,b,,".split(/,/, -1) { |x| p x }, ("aéb".split(/é/) { |x| p x, $~&.pre_match })
p "abc".split(/,/, 1) { p $~ }, ("x,y".split(/,/) { break 5 })
class Regexp; def ===(o) = (puts "eqq"; o == "b"); end
"z" =~ /z/; p %w[a b].grep(/a/), $~
