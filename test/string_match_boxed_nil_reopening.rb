class NilClass; def =~(s) = :nil_match; end
class Matcher
  def =~(s) = 42
end
def left(n) = n ? "abc" : nil
def run(n, arg) = left(n) =~ [arg].first
[true, false].each { |n| [/a/, Matcher.new, nil].each { |pat| p run(n, pat) } }
