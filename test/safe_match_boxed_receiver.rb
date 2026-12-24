class Matcher
  def =~(s) = 7
end
def operand(pat)
  puts "operand"
  pat
end
def match(s, pat) = s&.=~(operand(pat))
["x", nil].each { |s| [Matcher.new, /x/].each { |pat| p match(s, pat) } }
