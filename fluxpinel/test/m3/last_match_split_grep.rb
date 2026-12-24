# What split and grep leave in $~, and searches of a method that its caller does not see
def a1(r, s) = r === s
def a2(r, s) = (case s when r then 1 end)
def a3(r, s) = s.split(r)
def a4(r, s) = [s].grep(r)
def a5(r, s) = [s].any?(r)
def a6(r, s) = s.split(r, 2)
def a7(r, s) = s.send(:split, r)
def a8(r, s) = r.send(:===, s)
def a9(r, s) = (case s when *[r] then 1 end)
def b1(r, s) = (case [s]; in [^r] then 1; else 2 end)
def b2(r, s) = [s].slice_before(r).to_a
def b3(r, s) = [s].all?(r)
def b4(r, s) = [s].grep(r) { 1 }
def b5(r, s) = s.sub(r, "")
def b6(r, s) = s.public_send(:index, r)
def b7(r, s) = [s].map { |x| x.split(r) }
def b8(r, s) = s&.split(r)
def b9(r, s) = [s].find { |x| r === x }
def c1(r, s) = s.each_line(chomp: true).map { |l| l.split(r, 2) }
def c2(r, s) = [s].partition { |x| r === x }
def c3(r, s) = [s].none?(r)
def c4(r, s) = [s].slice_after(r).to_a
def c5(r, s) = [s].one?(r)
def c6(r, s) = [s].grep_v(r)
M = %i[a1 a2 a3 a4 a5 a6 a7 a8 a9 b1 b2 b3 b4 b5 b6 b7 b8 b9 c1 c2 c3 c4 c5 c6]
M.each do |m|
  "zq" =~ /q/
  r = send(m, /b/, "abc")
  puts "#{m} #{r.inspect} #{$~.inspect}"
end
def direct
  "zq" =~ /q/; a1(/b/, "abc"); p $~
  "zq" =~ /q/; a3(/b/, "abc"); p $~
  "zq" =~ /q/; b7(/b/, "abc"); p $~
end
direct
"zq" =~ /q/
["a,b"].each { |x| x.split(/,/) }
p $~
["a,b"].each { |x| x.split(/,/, 2) }
p $~
P = ->(s) { s.split(/,/, 2); $~ }
"zq" =~ /q/
p P.("1,2"), $~
# errors through the frames, and searches in blocks of the caller
class Bad; def to_str = raise("no"); end
class Str; def to_str = "abc"; end
def e1
  "zq" =~ /q/
  begin; [Bad.new].grep(/b/); rescue => e; p e.class; end
  p $~
  p [Str.new].grep(/b/).size, $~
  begin; ["a\xff"].grep(/é/); rescue => e; p e.class; end
  p $~
  begin; ["a\xff"].split(/é/); rescue => e; p e.class; end
  begin; "a\xff".split(/é/); rescue => e; p e.class; end
  p $~
end
e1
def y1 = [1].each { yield }
def e2
  "zq" =~ /q/
  y1 { "ab".split(/b/, 2) }
  p $~
  y1 { /a/ === "ba" }
  p $~
end
e2
RE = /b/
Low = /b/
def c1(s) = (case s; when RE then 1; else 2; end)
def c2(s) = (case s; when String then 1; else 2; end)
def c3(s) = RE === s
def c4(s) = (case s; in RE then 1; else 2; end)
def c5(s) = (case { a: s }; in { a: RE } then 1; else 2; end)
def c6(s) = (case s; when "x", RE then $~; end)
def c7(s) = (case s; when /(b)/ then $1; end)
def c8(s) = s.__send__(:split, RE, 2)
def c9(s) = [s].grep(RE) { |x| $~[0] }
def e5
  %i[c1 c2 c3 c4 c5 c6 c7 c8 c9].each do |m|
    "zq" =~ /q/
    p [m, send(m, "abc"), $~]
  end
end
e5
def e6
  "zq" =~ /q/
  e = "a,b".split(/,/, 2)
  x = $~
  "c,d".split(/,/)
  p e, x, $~, $1, x.pre_match
  t = Thread.new { "p,q".split(/,/, 2); $~ }
  p t.value, $~
  f = Fiber.new { "p,q".split(/,/, 2); Fiber.yield $~; $~ }
  p f.resume, $~, f.resume
end
e6
s = +"a,b"
s.split(/,/, 2)
s << "zz"
p $~.post_match, $~.string
p "aéb".b.split(/\xC3/n, 2).size, $~
def left(s, r, *l)
  "zq" =~ /q/
  s.split(r, *l)
  $~ && [$~[0], $~.pre_match]
end
["", "a", "a,b", "a,,b,", "aébé,c", "a b"].each do |s|
  [/,/, //, /(,)/, /x*/, /\z/, /é/, / /].each { |r| p [s, r, left(s, r), [-1, 1, 2, 3].map { |l| left(s, r, l) }] }
end
