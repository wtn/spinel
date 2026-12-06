class Own
  def !~(x) = :own
end
class Other
  def =~(x) = 7
end
def before(v) = v !~ /a/
[Own.new, Other.new].each { |v| p before(v) }
class Own
  remove_method :!~
end
