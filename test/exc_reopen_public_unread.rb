# a `public` whose names are not read from the source closes nothing
class StandardError
  def sec = 1
  def oth = 2
  private :sec, :oth
  %i[sec].each { |m| public m }
end
class RangeError
  NS = %i[oth]
  public(*NS)
end
p KeyError.new("x").sec
p RangeError.new("x").oth
