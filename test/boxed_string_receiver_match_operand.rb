class Matcher
  def =~(s) = 7
end
def match(s, pat) = s =~ pat
["x", nil].each { |s| [Matcher.new, /x/].each { |pat| p match(s, pat) } }
class Receiver
  def =~(rhs) = :receiver
end
class S < String
  def =~(rhs) = :sub
end
[Receiver.new, S.new("abc"), "abc", nil].each do |s|
  [Matcher.new, /b/, "x", nil].each do |q|
    begin
      p match(s, q)
    rescue StandardError => e
      p e.class
    end
  end
end
class Plain < String; end
p match(Plain.new("abc"), Matcher.new)
