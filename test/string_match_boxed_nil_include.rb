module N
  def =~(value) = :module_match
end
class NilClass
  include N
end
def match(arg) = "abc" =~ [arg].first
[nil, /a/].each { |pat| p match(pat) }
