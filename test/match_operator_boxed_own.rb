# a boxed receiver reaches the program's `=~`, and `!~` is its negation
class W
  def =~(o) = o == 1 ? nil : "W#{o.class}"
end

def t
  p yield
rescue StandardError => e
  puts "#{e.class}: #{e.message.lines.first}"
end

[W.new, "abc", :abc, nil, 5, /q/].each do |v|
  [/b/, 1, "b", nil, :b].each do |o|
    t { v =~ o }
    t { v !~ o }
  end
  t { v =~ /c/ }
  t { v !~ /c/ }
end

# an object of a class with no `=~` raises as before, beside one that has it
class Sub < W; end
class Bare; end
S = Struct.new(:a)
class Missing
  def method_missing(n, *a) = super
end
class Own < StandardError
  def =~(o) = "E"
end
re = [/b/, 1][0]
[Sub.new, Bare.new, S.new(1), Missing.new, Own.new, RuntimeError.new("x"), 1.5, 2**40, [1], {a: 1}, (1..2), W, true,
 nil].each do |v|
  puts v.class
  t { v =~ /b/ }
  t { v !~ /b/ }
  t { v =~ re }
  t { v !~ re }
end

# a Regexp held in a variable, against a String and beside it
def held(x, re) = [x =~ re, x !~ re]
def pick(n) = n > 0 ? /b/ : nil
[W.new, "ab", :ab, nil, 5].each do |v|
  t { held(v, /b/) }
  t { v =~ /a#{[1, "x"][0]}/ }
  t { v =~ pick(1) }
  t { v =~ pick(0) }
end
