class S < String
  def =~(s) = :own
end
class Matcher
  def =~(s) = :matcher
end
def match(arg) = "abc" =~ [arg].first
[S.new("x"), Matcher.new, nil, "x"].each do |v|
  begin
    p match(v)
  rescue StandardError => e
    p e.class
  end
end
