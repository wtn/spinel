# a computed respond_to? of a name a splatted list keeps private
class StandardError
  def sec = 1
  def oth = 2
  def pub = 3
  private(*%i[sec])
  protected(*[:oth])
end
e = KeyError.new("x")
i = ARGV.size
p e.respond_to?([:sec][i]), e.respond_to?([:oth][i]), e.respond_to?([:pub][i])
