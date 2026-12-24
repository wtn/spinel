# the visibility a literal list of names gives a reopened exception's method
class KeyError
  def a = :a
  def b = :b
  def c = :c
  def d = :d
  def e = :e
  private :a, :b
  public(*%i[a])
  public(:e, *[:b])
  private(*%i[c])
  private(*%i[d])
  public(*%w[d])
  private :d
end
x = KeyError.new("x")
%i[a b c d e].size.times do |i|
  case i
  when 0 then p x.a
  when 1 then p x.b
  when 2 then begin; p x.c; rescue NoMethodError => err; puts err.message; end
  when 3 then begin; p x.d; rescue NoMethodError => err; puts err.message; end
  else p x.e
  end
end
