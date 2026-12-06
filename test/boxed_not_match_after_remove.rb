class Gone
  def !~(x) = :old
  remove_method :!~
end
class Other
  def =~(x) = 7
end
def match(xs) = xs.first !~ /a/
["a", nil].each { |o| p match([o]) }
