class Matcher
  def self.=~(value) = 42
end
def match(v) = "abc" =~ v
[Matcher, nil, /b/].each { |patt| p match(patt) }
